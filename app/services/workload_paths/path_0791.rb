# frozen_string_literal: true

module WorkloadPaths
  class Path0791
    INDEX = 791
    MODEL_OFFSETS = [146, 64, 19, 14, 31, 190, 79, 74].freeze
    SALT = 38469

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
