# frozen_string_literal: true

module WorkloadPaths
  class Path5083
    INDEX = 5083
    MODEL_OFFSETS = [95, 136, 82, 19, 73, 58, 9, 42, 173, 92, 187, 148].freeze
    SALT = 41387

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
