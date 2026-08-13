# frozen_string_literal: true

module WorkloadPaths
  class Path2912
    INDEX = 2912
    MODEL_OFFSETS = [104, 156, 186, 65, 163, 9, 111, 5, 82, 61].freeze
    SALT = 79531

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
