# frozen_string_literal: true

module WorkloadPaths
  class Path2463
    INDEX = 2463
    MODEL_OFFSETS = [175, 147, 63, 136, 14, 37, 21, 62].freeze
    SALT = 84746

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
