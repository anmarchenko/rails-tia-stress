# frozen_string_literal: true

module WorkloadPaths
  class Path0494
    INDEX = 494
    MODEL_OFFSETS = [12, 107, 93, 76, 70, 60, 183, 172, 116].freeze
    SALT = 96711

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
