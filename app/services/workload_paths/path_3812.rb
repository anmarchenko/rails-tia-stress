# frozen_string_literal: true

module WorkloadPaths
  class Path3812
    INDEX = 3812
    MODEL_OFFSETS = [25, 11, 198, 141, 149, 167, 30, 36, 163].freeze
    SALT = 92048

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
