# frozen_string_literal: true

module WorkloadPaths
  class Path0659
    INDEX = 659
    MODEL_OFFSETS = [115, 183, 120, 181, 58, 106, 108].freeze
    SALT = 89336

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
