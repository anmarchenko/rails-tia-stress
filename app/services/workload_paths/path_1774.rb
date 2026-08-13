# frozen_string_literal: true

module WorkloadPaths
  class Path1774
    INDEX = 1774
    MODEL_OFFSETS = [164, 173, 49, 165, 78, 185, 170, 169, 171, 12, 85, 123].freeze
    SALT = 57154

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
