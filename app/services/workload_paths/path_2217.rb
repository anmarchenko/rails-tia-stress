# frozen_string_literal: true

module WorkloadPaths
  class Path2217
    INDEX = 2217
    MODEL_OFFSETS = [108, 83, 9, 110, 0, 199, 16, 5, 93, 149, 164, 160].freeze
    SALT = 53192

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
