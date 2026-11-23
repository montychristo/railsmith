module LabelCallers
  def self.add_one(code)
    AddLabel.call(code)
  end

  def self.import_batch(codes)
    Label.transaction do
      codes.each { |code| AddLabel.call(code) }
    end
  end
end
