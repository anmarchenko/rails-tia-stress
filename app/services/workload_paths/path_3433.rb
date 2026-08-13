# frozen_string_literal: true

module WorkloadPaths
  class Path3433
    INDEX = 3433
    MODEL_OFFSETS = [32, 189, 20, 18, 60, 139, 115].freeze
    SALT = 87384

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
