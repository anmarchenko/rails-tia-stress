# frozen_string_literal: true

module WorkloadPaths
  class Path0488
    INDEX = 488
    MODEL_OFFSETS = [103, 181, 87, 117, 154, 197, 14, 170].freeze
    SALT = 32567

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
