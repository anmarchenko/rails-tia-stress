# frozen_string_literal: true

module WorkloadPaths
  class Path3024
    INDEX = 3024
    MODEL_OFFSETS = [180, 153, 11, 168, 23].freeze
    SALT = 59387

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
