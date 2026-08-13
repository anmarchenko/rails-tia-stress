# frozen_string_literal: true

module WorkloadPaths
  class Path2594
    INDEX = 2594
    MODEL_OFFSETS = [163, 28, 66, 193, 139, 175, 135, 95, 120, 183, 98].freeze
    SALT = 20704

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
