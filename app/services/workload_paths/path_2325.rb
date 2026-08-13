# frozen_string_literal: true

module WorkloadPaths
  class Path2325
    INDEX = 2325
    MODEL_OFFSETS = [51, 124, 37, 150, 7, 155, 125, 79, 11, 45].freeze
    SALT = 52810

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
