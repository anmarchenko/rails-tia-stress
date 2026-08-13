# frozen_string_literal: true

module WorkloadPaths
  class Path5796
    INDEX = 5796
    MODEL_OFFSETS = [171, 81, 195, 158, 70, 74, 26, 103, 109, 127].freeze
    SALT = 45387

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
