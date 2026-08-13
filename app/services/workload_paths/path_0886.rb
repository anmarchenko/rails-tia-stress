# frozen_string_literal: true

module WorkloadPaths
  class Path0886
    INDEX = 886
    MODEL_OFFSETS = [32, 85, 189, 162, 16, 60, 177, 31, 2].freeze
    SALT = 67402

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
