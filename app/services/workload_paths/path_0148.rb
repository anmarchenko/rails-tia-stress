# frozen_string_literal: true

module WorkloadPaths
  class Path0148
    INDEX = 148
    MODEL_OFFSETS = [126, 32, 147, 52, 165, 33, 157, 173, 61, 155, 13, 14].freeze
    SALT = 18851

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
