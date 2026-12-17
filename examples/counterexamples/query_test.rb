# frozen_string_literal: true

require "active_record"
require "active_record/testing/query_assertions"
require "active_support/test_case"
require "sqlite3"
require "minitest/autorun"

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ":memory:")
ActiveRecord::Base.connection_pool.with_connection do |db|
  db.create_table(:shelves) { |t| t.string :name, null: false }
  db.create_table(:books) do |t|
    t.string :title, null: false
    t.references :shelf, null: false
  end
end

class Shelf < ActiveRecord::Base
end

class Book < ActiveRecord::Base
  belongs_to :shelf

  def self.labels(count)
    order(:id).limit(count).preload(:shelf).map { |book| [book.title, book.shelf.name] }
  end
end

class BookLabelsTest < ActiveSupport::TestCase
  include ActiveRecord::Assertions::QueryAssertions

  def test_labels_and_query_count_as_the_list_grows
    expected = (1..5).map do |i|
      shelf = Shelf.create!(name: "Shelf #{i}")
      book = Book.create!(title: "Book #{i}", shelf: shelf)
      [book.title, shelf.name]
    end

    [1, 5].each do |size|
      assert_queries_count(2) do
        assert_equal expected.first(size), Book.labels(size)
      end
    end
  end
end
