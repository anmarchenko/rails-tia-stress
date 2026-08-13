# frozen_string_literal: true

module WorkloadPaths
  class Path6757
    INDEX = 6757
    MODEL_OFFSETS = [161, 14, 140, 137, 156, 59, 171, 26].freeze
    SALT = 34617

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
