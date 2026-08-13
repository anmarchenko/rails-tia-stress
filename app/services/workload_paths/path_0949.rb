# frozen_string_literal: true

module WorkloadPaths
  class Path0949
    INDEX = 949
    MODEL_OFFSETS = [148, 58, 14, 69, 174, 157, 47, 112, 187, 78, 54].freeze
    SALT = 18992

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
