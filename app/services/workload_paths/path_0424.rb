# frozen_string_literal: true

module WorkloadPaths
  class Path0424
    INDEX = 424
    MODEL_OFFSETS = [113, 115, 23, 55, 116, 114, 74].freeze
    SALT = 58655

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
