# frozen_string_literal: true

module WorkloadPaths
  class Path2262
    INDEX = 2262
    MODEL_OFFSETS = [105, 57, 188, 137, 66, 115, 62, 170, 127, 109, 61].freeze
    SALT = 49870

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
