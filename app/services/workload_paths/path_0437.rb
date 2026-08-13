# frozen_string_literal: true

module WorkloadPaths
  class Path0437
    INDEX = 437
    MODEL_OFFSETS = [172, 120, 111, 185, 136, 24, 47, 187, 181, 13, 150, 36].freeze
    SALT = 76765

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
