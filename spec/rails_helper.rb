# frozen_string_literal: true

ENV["RAILS_ENV"] ||= "test"

require "spec_helper"
require_relative "../config/environment"
abort("The Rails environment is running in production mode!") if Rails.env.production?
require "rspec/rails"

# Load namespace-only files before any RSpec suite or example can start TIA
# coverage. Zeitwerk may otherwise load them on first constant access, making
# their attribution depend on platform-specific eager-loading order.
require Rails.root.join("app/models/workload_models").to_s
require Rails.root.join("app/services/workload_paths").to_s

Dir[Rails.root.join("spec/support/**/*.rb")].sort.each { |file| require file }

ActiveRecord::Migration.maintain_test_schema!

RSpec.configure do |config|
  config.fixture_paths = [Rails.root.join("spec/fixtures")]
  config.use_transactional_fixtures = true
  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!
  config.include FactoryBot::Syntax::Methods

  config.after do
    next unless ENV.fetch("WORKLOAD_CUSTOM_IMPACTED_FILES", "true") != "false"
    next unless defined?(Datadog::CI)
    next unless Datadog.configuration.ci.itr_enabled

    active_test = Datadog::CI.active_test
    next if active_test.nil?

    seed = RSpec.current_example.metadata.fetch(:workload_seed)
    files = Workload::FrontendFiles.for_seed(seed)
    if ENV.fetch("WORKLOAD_ABSOLUTE_CUSTOM_IMPACTED_FILES", "false") == "true"
      files = files.map { |file| Rails.root.join(file).to_s }
    end

    batch_size = Integer(ENV.fetch("WORKLOAD_CUSTOM_IMPACTED_FILES_BATCH_SIZE", files.length.to_s), 10)
    raise ArgumentError, "WORKLOAD_CUSTOM_IMPACTED_FILES_BATCH_SIZE must be positive" unless batch_size.positive?

    files.each_slice(batch_size) { |batch| active_test.add_impacted_files(batch) }
  end
end
