module TopPicks
  def self.call(relation, limit:)
    relation.reorder(:id).limit(limit).pluck(:id)
  end
end
