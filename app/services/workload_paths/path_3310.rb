# frozen_string_literal: true

module WorkloadPaths
  class Path3310
    INDEX = 3310
    MODEL_OFFSETS = [117, 72, 12, 36, 133, 49, 109, 35, 137, 14].freeze
    SALT = 29414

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
