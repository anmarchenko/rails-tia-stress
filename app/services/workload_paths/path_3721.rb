# frozen_string_literal: true

module WorkloadPaths
  class Path3721
    INDEX = 3721
    MODEL_OFFSETS = [63, 65, 157, 120, 16, 60, 144, 184, 66, 46, 149].freeze
    SALT = 88648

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
