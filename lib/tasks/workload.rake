# frozen_string_literal: true

namespace :workload do
  desc "Generate the configured number of deterministic RSpec suites and examples"
  task :generate do
    ruby Rails.root.join("script/generate_specs").to_s
  end
end
