module DigestSettingsCallers
  def self.submit_form(subscription, params)
    UpdateDigestSettings.call(subscription, {
      enabled: params.fetch("enabled") == "1",
      delivery_window: params.fetch("delivery_window")
    })
  end

  def self.sync_window(subscription, window)
    UpdateDigestSettings.call(subscription, { delivery_window: window })
  end
end
