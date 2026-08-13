# frozen_string_literal: true

module WorkloadPaths
  class Path4975
    INDEX = 4975
    MODEL_OFFSETS = [174, 53, 100, 179, 144, 55, 163].freeze
    SALT = 74195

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
