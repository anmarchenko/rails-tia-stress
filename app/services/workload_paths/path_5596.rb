# frozen_string_literal: true

module WorkloadPaths
  class Path5596
    INDEX = 5596
    MODEL_OFFSETS = [77, 20, 146, 156, 6, 14, 79, 195, 27, 61].freeze
    SALT = 53714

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
