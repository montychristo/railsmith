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

def verify_settings(variant, scenario, enabled, saved_window, expected)
  subscription = Subscription.create!(enabled: enabled, delivery_window: saved_window)
  yield subscription
  actual = subscription.reload.values_at(:enabled, :delivery_window)
  return if actual == expected

  abort "#{variant}: #{scenario} from #{[enabled, saved_window].inspect} " \
    "expected #{expected.inspect}, got #{actual.inspect}"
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
    saved_windows = %w[morning evening]
    cases = [false, true].product(saved_windows, ["", *saved_windows])

    cases.each do |enabled, saved_window, window|
      expected_window = window.empty? && variant != "base" ? saved_window : window
      { "0" => false, "1" => true }.each do |form_value, requested_enabled|
        # The seeded patch drops an explicit false, leaving the saved setting in place.
        expected_enabled = requested_enabled || (variant == "a" && enabled)
        scenario = "form enabled=#{form_value}, window=#{window.inspect}"
        verify_settings(variant, scenario, enabled, saved_window, [expected_enabled, expected_window]) do |subscription|
          callers.submit_form(subscription, { "enabled" => form_value, "delivery_window" => window })
        end
      end

      verify_settings(variant, "sync window=#{window.inspect}", enabled, saved_window, [enabled, expected_window]) do |subscription|
        callers.sync_window(subscription, window)
      end
    end

    puts "#{variant}: verified #{cases.size * 3} persisted settings outcomes"
  end
end
