# frozen_string_literal: true

module WorkloadPaths
  class Path3403
    INDEX = 3403
    MODEL_OFFSETS = [169, 70, 19, 2, 92, 128, 15, 85, 86, 157].freeze
    SALT = 51110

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
