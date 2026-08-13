# frozen_string_literal: true

module WorkloadPaths
  class Path2728
    INDEX = 2728
    MODEL_OFFSETS = [73, 155, 31, 127, 32, 43, 60, 190, 179].freeze
    SALT = 44112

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
