# frozen_string_literal: true

module WorkloadPaths
  class Path1314
    INDEX = 1314
    MODEL_OFFSETS = [113, 17, 45, 50, 22, 94, 175, 19, 51].freeze
    SALT = 60977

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
