class UpdateDigestSettings
  def self.call(subscription, attributes)
    subscription.update!(attributes)
  end
end
