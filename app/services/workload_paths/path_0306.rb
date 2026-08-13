# frozen_string_literal: true

module WorkloadPaths
  class Path0306
    INDEX = 306
    MODEL_OFFSETS = [82, 5, 169, 105, 2].freeze
    SALT = 43942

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
