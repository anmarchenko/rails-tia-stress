# frozen_string_literal: true

module WorkloadPaths
  class Path3714
    INDEX = 3714
    MODEL_OFFSETS = [76, 25, 43, 135, 142, 113, 41, 83].freeze
    SALT = 61709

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
