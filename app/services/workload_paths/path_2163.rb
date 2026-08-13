# frozen_string_literal: true

module WorkloadPaths
  class Path2163
    INDEX = 2163
    MODEL_OFFSETS = [175, 87, 78, 29, 165, 141, 133, 95, 191, 127, 177, 162].freeze
    SALT = 72743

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
