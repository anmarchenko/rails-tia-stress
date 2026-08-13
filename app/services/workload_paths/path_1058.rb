# frozen_string_literal: true

module WorkloadPaths
  class Path1058
    INDEX = 1058
    MODEL_OFFSETS = [11, 35, 116, 90, 112, 166, 196, 57, 163].freeze
    SALT = 73074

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
