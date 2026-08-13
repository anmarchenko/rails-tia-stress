# frozen_string_literal: true

module WorkloadPaths
  class Path0165
    INDEX = 165
    MODEL_OFFSETS = [104, 27, 35, 28, 164, 81, 178, 85, 58, 148].freeze
    SALT = 39147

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
