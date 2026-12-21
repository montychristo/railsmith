require "active_record"
require "fileutils"
require "tmpdir"

class Label < ActiveRecord::Base
end

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ":memory:")
ActiveRecord::Schema.define do
  suppress_messages do
    create_table :labels do |table|
      table.string :code, null: false
      table.string :display_name, null: false
    end
  end
end

def verify_reserved_insert(variant, caller)
  inserted = false
  observe_insert = lambda do |event|
    payload = event.payload
    next unless payload[:sql].start_with?('INSERT INTO "labels" ') && payload[:affected_rows] == 1

    inserted ||= payload[:binds].any? do |bind|
      bind.name == "code" && bind.value_for_database == "reserved"
    end
  end
  ActiveSupport::Notifications.subscribed(observe_insert, "sql.active_record") { yield }
  abort "#{variant}: #{caller} did not insert the reserved label" unless inserted
end

expected_batches = {
  "base" => [%w[blue blue], %w[green green]],
  "a" => [%w[blue BLUE], %w[reserved RESERVED], %w[green GREEN]],
  "b" => [%w[blue BLUE], %w[green GREEN]],
}

expected_batches.each do |variant, expected_batch|
  Dir.mktmpdir("review-rollback") do |root|
    operation = File.join(root, "app/services/add_label.rb")
    FileUtils.mkdir_p(File.dirname(operation))
    FileUtils.cp(File.join(__dir__, "add_label.rb"), operation)
    if variant != "base"
      patch = File.join(__dir__, "#{variant}.diff")
      system("git", "apply", "--unidiff-zero", "--whitespace=error", patch, chdir: root, exception: true)
    end

    # A separate namespace prevents methods from surviving a variant change.
    scope = Module.new
    load operation, scope
    load File.join(__dir__, "callers.rb"), scope
    callers = scope.const_get(:LabelCallers)

    Label.delete_all
    verify_reserved_insert(variant, "standalone") { callers.add_one("reserved") }
    abort "#{variant}: standalone rejection left a row" if Label.exists?
    callers.add_one("blue")
    actual_single = Label.pluck(:code, :display_name)
    expected_single = [expected_batch.first]
    unless actual_single == expected_single
      abort "#{variant}: standalone expected #{expected_single.inspect}, got #{actual_single.inspect}"
    end
    puts "#{variant}: standalone rejection and acceptance passed"

    Label.delete_all
    verify_reserved_insert(variant, "batch") { callers.import_batch(%w[blue reserved green]) }
    actual_batch = Label.order(:id).pluck(:code, :display_name)
    unless actual_batch == expected_batch
      abort "#{variant}: batch expected #{expected_batch.inspect}, got #{actual_batch.inspect}"
    end
    puts "#{variant}: batch rows #{actual_batch.inspect}"
  end
end
