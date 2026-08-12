# frozen_string_literal: true

module Workload
  module FrontendFiles
    ALL = Array.new(FRONTEND_FILE_COUNT) do |offset|
      format("app/javascript/generated/asset_%04d.js", offset + 1)
    end.freeze

    def self.for_seed(seed)
      [ALL.first] + ALL.drop(1).sample(FRONTEND_FILES_PER_TEST - 1, random: Random.new(seed))
    end
  end
end
