# frozen_string_literal: true

module WorkloadPaths
  class Path2294
    INDEX = 2294
    MODEL_OFFSETS = [22, 41, 68, 87, 85, 177, 93, 75, 131, 17, 20, 45].freeze
    SALT = 92253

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
