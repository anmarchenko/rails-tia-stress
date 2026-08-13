# frozen_string_literal: true

module WorkloadPaths
  class Path2913
    INDEX = 2913
    MODEL_OFFSETS = [31, 112, 61, 74, 116, 174, 7, 35].freeze
    SALT = 52940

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
