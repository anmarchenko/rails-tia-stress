# frozen_string_literal: true

module WorkloadPaths
  class Path2499
    INDEX = 2499
    MODEL_OFFSETS = [2, 98, 50, 17, 131, 54, 183, 82, 74, 22, 149].freeze
    SALT = 94671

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
