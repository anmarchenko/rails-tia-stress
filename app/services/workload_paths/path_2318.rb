# frozen_string_literal: true

module WorkloadPaths
  class Path2318
    INDEX = 2318
    MODEL_OFFSETS = [95, 192, 136, 195, 184, 145, 118, 117].freeze
    SALT = 94939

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
