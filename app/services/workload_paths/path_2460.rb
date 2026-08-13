# frozen_string_literal: true

module WorkloadPaths
  class Path2460
    INDEX = 2460
    MODEL_OFFSETS = [113, 59, 159, 163, 92, 95, 41, 130, 139, 57, 155, 184].freeze
    SALT = 48000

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
