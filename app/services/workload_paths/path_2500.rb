# frozen_string_literal: true

module WorkloadPaths
  class Path2500
    INDEX = 2500
    MODEL_OFFSETS = [97, 9, 85, 99, 48, 156, 45, 112].freeze
    SALT = 53035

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
