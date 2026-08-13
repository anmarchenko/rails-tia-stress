# frozen_string_literal: true

module WorkloadPaths
  class Path2190
    INDEX = 2190
    MODEL_OFFSETS = [59, 199, 133, 6, 189, 64, 46, 186, 83, 87, 120, 116].freeze
    SALT = 44790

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
