# frozen_string_literal: true

module WorkloadPaths
  class Path2246
    INDEX = 2246
    MODEL_OFFSETS = [36, 195, 10, 79, 20, 51, 57, 45].freeze
    SALT = 44865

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
