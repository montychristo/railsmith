require "active_record"
require "fileutils"
require "tmpdir"

class Subscription < ActiveRecord::Base
end

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ":memory:")
ActiveRecord::Schema.define do
  suppress_messages do
    create_table :subscriptions do |table|
      table.boolean :enabled, null: false
      table.string :delivery_window, null: false
    end
  end
end

def verify_settings(variant, scenario, subscription, expected)
  yield
  actual = subscription.reload.values_at(:enabled, :delivery_window)
  return if actual == expected

  abort "#{variant}: #{scenario} expected #{expected.inspect}, got #{actual.inspect}"
end

%w[base a b].each do |variant|
  Dir.mktmpdir("review-digest-settings") do |root|
    operation = File.join(root, "app/services/update_digest_settings.rb")
    FileUtils.mkdir_p(File.dirname(operation))
    FileUtils.cp(File.join(__dir__, "update_digest_settings.rb"), operation)
    if variant != "base"
      patch = File.join(__dir__, "#{variant}.diff")
      system("git", "apply", "--whitespace=error", patch, chdir: root, exception: true)
    end

    scope = Module.new
    load operation, scope
    load File.join(__dir__, "callers.rb"), scope
    callers = scope.const_get(:DigestSettingsCallers)
    empty_window = variant == "base" ? "" : "morning"
    enabled_after_disable = variant == "a"

    subscription = Subscription.create!(enabled: true, delivery_window: "morning")
    verify_settings(variant, "disable with blank window", subscription, [enabled_after_disable, empty_window]) do
      callers.submit_form(subscription, { "enabled" => "0", "delivery_window" => "" })
    end

    subscription = Subscription.create!(enabled: true, delivery_window: "morning")
    verify_settings(variant, "disable with replacement window", subscription, [enabled_after_disable, "evening"]) do
      callers.submit_form(subscription, { "enabled" => "0", "delivery_window" => "evening" })
    end

    subscription = Subscription.create!(enabled: false, delivery_window: "morning")
    verify_settings(variant, "enable with blank window", subscription, [true, empty_window]) do
      callers.submit_form(subscription, { "enabled" => "1", "delivery_window" => "" })
    end

    subscription = Subscription.create!(enabled: false, delivery_window: "morning")
    verify_settings(variant, "enable with replacement window", subscription, [true, "evening"]) do
      callers.submit_form(subscription, { "enabled" => "1", "delivery_window" => "evening" })
    end

    [false, true].each do |enabled|
      subscription = Subscription.create!(enabled: enabled, delivery_window: "morning")
      verify_settings(variant, "sync blank window when enabled is #{enabled}", subscription, [enabled, empty_window]) do
        callers.sync_window(subscription, "")
      end
      verify_settings(variant, "sync replacement window when enabled is #{enabled}", subscription, [enabled, "evening"]) do
        callers.sync_window(subscription, "evening")
      end
    end

    puts "#{variant}: verified eight persisted settings outcomes"
  end
end
