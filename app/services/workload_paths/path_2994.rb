# frozen_string_literal: true

module WorkloadPaths
  class Path2994
    INDEX = 2994
    MODEL_OFFSETS = [160, 57, 69, 193, 17, 23, 28, 176, 44, 113, 96].freeze
    SALT = 68570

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
