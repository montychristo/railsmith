require "active_record"
require "fileutils"
require "tmpdir"

class Book < ActiveRecord::Base
end

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ":memory:")
ActiveRecord::Schema.define do
  suppress_messages do
    create_table :books do |table|
      table.integer :shelf_id, null: false
      table.boolean :listed, null: false
      table.string :title, null: false
      table.integer :rank, null: false
    end
    # A rank-only query can use this index and visit tied rows in descending ID order.
    add_index :books, %i[shelf_id listed rank id], order: { rank: :desc, id: :desc }
  end
end

low = Book.create!(shelf_id: 1, listed: true, title: "Asters", rank: 1).id
high_first = Book.create!(shelf_id: 1, listed: true, title: "Willows", rank: 5).id
high_second = Book.create!(shelf_id: 1, listed: true, title: "Reeds", rank: 5).id
Book.create!(shelf_id: 1, listed: false, title: "Acorns", rank: 9)
Book.create!(shelf_id: 2, listed: true, title: "Alder", rank: 9)

baseline = [low, high_first, high_second]
ranked = [high_first, high_second, low]
expected = {
  "base" => { home: baseline, preview: baseline },
  "a" => { home: ranked, preview: [low, high_second, high_first] },
  "b" => { home: ranked, preview: ranked }
}

expected.each do |variant, callers_expected|
  Dir.mktmpdir("review-shelf-order") do |root|
    query = File.join(root, "app/queries/top_picks.rb")
    FileUtils.mkdir_p(File.dirname(query))
    FileUtils.cp(File.join(__dir__, "top_picks.rb"), query)
    if variant != "base"
      patch = File.join(__dir__, "#{variant}.diff")
      system("git", "apply", "--whitespace=error", patch, chdir: root, exception: true)
    end

    scope = Module.new
    load query, scope
    load File.join(__dir__, "callers.rb"), scope
    callers = scope.const_get(:ShelfCallers)
    callers_expected.each do |caller, ordered_ids|
      { 1 => ordered_ids, 3 => [] }.each do |shelf_id, ids|
        [0, 1, 2, 5].each do |limit|
          actual = callers.public_send(caller, shelf_id, limit: limit)
          next if actual == ids.first(limit)

          abort "#{variant}: #{caller}, shelf #{shelf_id}, limit #{limit}: " \
            "expected #{ids.first(limit).inspect}, got #{actual.inspect}"
        end
      end
    end
    puts "#{variant}: verified 16 top-picks results across both callers"
  end
end
