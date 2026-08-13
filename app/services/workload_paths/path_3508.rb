# frozen_string_literal: true

module WorkloadPaths
  class Path3508
    INDEX = 3508
    MODEL_OFFSETS = [146, 98, 107, 194, 59, 199, 149].freeze
    SALT = 48521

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
