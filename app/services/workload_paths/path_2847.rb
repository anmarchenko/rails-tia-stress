# frozen_string_literal: true

module WorkloadPaths
  class Path2847
    INDEX = 2847
    MODEL_OFFSETS = [154, 132, 7, 11, 92, 60, 81, 197, 46, 16, 119].freeze
    SALT = 90623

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
