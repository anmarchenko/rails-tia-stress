# frozen_string_literal: true

module WorkloadPaths
  class Path2024
    INDEX = 2024
    MODEL_OFFSETS = [23, 22, 95, 84, 62, 21, 126, 71, 32].freeze
    SALT = 11307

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
