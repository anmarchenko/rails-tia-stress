# frozen_string_literal: true

module WorkloadPaths
  class Path2157
    INDEX = 2157
    MODEL_OFFSETS = [156, 36, 135, 129, 16, 109, 41].freeze
    SALT = 86116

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
