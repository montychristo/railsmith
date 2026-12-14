# frozen_string_literal: true

require "active_record"
require "sqlite3"
require "minitest/autorun"

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ":memory:")
ActiveRecord::Base.connection_pool.with_connection do |db|
  db.create_table(:notes) do |t|
    t.string :body, null: false
    t.boolean :archived, null: false
  end
  db.create_table(:archive_entries) do |t|
    t.references :note, null: false
  end
end

class Note < ActiveRecord::Base
  has_many :archive_entries, dependent: :destroy
end

class ArchiveEntry < ActiveRecord::Base
  belongs_to :note
end

# Deliberately wrong for this contract. A history entry only refers to a note.
class OwningEntry < ActiveRecord::Base
  self.table_name = "archive_entries"
  belongs_to :note, dependent: :destroy
end

class HistoryTest < Minitest::Test
  def restored_note_with_entry(entry_type)
    note = Note.create!(body: "Bring a map", archived: true)
    entry = entry_type.create!(note: note)
    note.update!(archived: false)
    [note.id, entry.id]
  end

  def test_the_reverse_cascade_also_erases_the_restored_note
    note_id, entry_id = restored_note_with_entry(OwningEntry)
    OwningEntry.find(entry_id).destroy!

    refute ArchiveEntry.exists?(entry_id)
    refute Note.exists?(note_id), "the deliberately broken control should reproduce the loss"
  end

  def test_removing_history_keeps_the_restored_note
    note_id, entry_id = restored_note_with_entry(ArchiveEntry)
    ArchiveEntry.find(entry_id).destroy!

    refute ArchiveEntry.exists?(entry_id)
    restored = Note.find(note_id)
    refute restored.archived?
    assert_equal "Bring a map", restored.body
  end

  def test_permanent_deletion_removes_the_notes_history
    note_id, entry_id = restored_note_with_entry(ArchiveEntry)
    Note.find(note_id).destroy!

    refute Note.exists?(note_id)
    refute ArchiveEntry.exists?(entry_id)
  end
end
