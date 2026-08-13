# frozen_string_literal: true

module WorkloadPaths
  class Path2466
    INDEX = 2466
    MODEL_OFFSETS = [36, 140, 136, 13, 192, 65].freeze
    SALT = 77560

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
