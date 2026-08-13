# frozen_string_literal: true

module WorkloadPaths
  class Path1450
    INDEX = 1450
    MODEL_OFFSETS = [56, 143, 172, 36, 142, 57, 49, 187, 151, 123].freeze
    SALT = 57299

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
