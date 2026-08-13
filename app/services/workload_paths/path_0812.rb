# frozen_string_literal: true

module WorkloadPaths
  class Path0812
    INDEX = 812
    MODEL_OFFSETS = [11, 10, 15, 0, 101, 57, 27].freeze
    SALT = 16177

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
