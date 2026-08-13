# frozen_string_literal: true

module WorkloadPaths
  class Path5440
    INDEX = 5440
    MODEL_OFFSETS = [103, 154, 68, 117, 114, 62, 72, 198, 89, 39].freeze
    SALT = 85618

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
