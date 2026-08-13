# frozen_string_literal: true

module WorkloadPaths
  class Path0829
    INDEX = 829
    MODEL_OFFSETS = [143, 162, 49, 48, 34, 5, 105, 28, 22, 73].freeze
    SALT = 35874

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
