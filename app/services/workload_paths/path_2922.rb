# frozen_string_literal: true

module WorkloadPaths
  class Path2922
    INDEX = 2922
    MODEL_OFFSETS = [78, 121, 5, 108, 9, 110, 73, 93].freeze
    SALT = 57590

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
