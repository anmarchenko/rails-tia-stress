# frozen_string_literal: true

ENV["RAILS_ENV"] ||= "test"

require "spec_helper"
require_relative "../config/environment"
abort("The Rails environment is running in production mode!") if Rails.env.production?
require "rspec/rails"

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

    seed = RSpec.current_example.metadata.fetch(:workload_seed)
    Datadog::CI.active_test&.add_impacted_files(Workload::FrontendFiles.for_seed(seed))
  end
end
