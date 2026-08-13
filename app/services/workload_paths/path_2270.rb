# frozen_string_literal: true

module WorkloadPaths
  class Path2270
    INDEX = 2270
    MODEL_OFFSETS = [48, 17, 24, 64, 34, 69, 12, 72, 171, 123].freeze
    SALT = 87861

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
