# frozen_string_literal: true

module WorkloadPaths
  class Path0260
    INDEX = 260
    MODEL_OFFSETS = [59, 89, 19, 135, 198, 74, 23, 40, 183, 58, 30].freeze
    SALT = 41316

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
