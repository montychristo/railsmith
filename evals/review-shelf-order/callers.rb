module ShelfCallers
  def self.home(shelf_id, limit:)
    books = Book.where(shelf_id: shelf_id, listed: true)
    TopPicks.call(books, limit: limit)
  end

  def self.preview(shelf_id, limit:)
    books = Book.where(shelf_id: shelf_id).where(listed: true).order(:title)
    TopPicks.call(books, limit: limit)
  end
end
