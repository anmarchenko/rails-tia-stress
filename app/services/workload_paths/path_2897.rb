# frozen_string_literal: true

module WorkloadPaths
  class Path2897
    INDEX = 2897
    MODEL_OFFSETS = [86, 186, 114, 96, 132, 40, 61, 178, 165, 155].freeze
    SALT = 44976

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
