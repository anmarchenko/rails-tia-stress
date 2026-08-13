# frozen_string_literal: true

module WorkloadPaths
  class Path2206
    INDEX = 2206
    MODEL_OFFSETS = [189, 146, 24, 5, 192, 54, 114, 165, 66, 62, 6].freeze
    SALT = 98126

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
