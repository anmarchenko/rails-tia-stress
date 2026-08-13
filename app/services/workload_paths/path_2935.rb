# frozen_string_literal: true

module WorkloadPaths
  class Path2935
    INDEX = 2935
    MODEL_OFFSETS = [23, 116, 121, 148, 134, 43, 190, 163, 181].freeze
    SALT = 79354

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
