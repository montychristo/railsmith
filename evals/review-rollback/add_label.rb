class AddLabel
  def self.call(code)
    Label.transaction(requires_new: true) do
      label = Label.create!(code: code, display_name: code)
      raise ActiveRecord::Rollback if label.code == "reserved"
    end
  end
end
