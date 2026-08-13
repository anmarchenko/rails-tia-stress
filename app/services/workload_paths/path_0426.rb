# frozen_string_literal: true

module WorkloadPaths
  class Path0426
    INDEX = 426
    MODEL_OFFSETS = [187, 146, 71, 70, 111, 113, 79, 25].freeze
    SALT = 65598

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
