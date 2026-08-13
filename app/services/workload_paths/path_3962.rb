# frozen_string_literal: true

module WorkloadPaths
  class Path3962
    INDEX = 3962
    MODEL_OFFSETS = [28, 32, 127, 92, 196, 93, 161, 16].freeze
    SALT = 40622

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
