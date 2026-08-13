# frozen_string_literal: true

module WorkloadPaths
  class Path2386
    INDEX = 2386
    MODEL_OFFSETS = [0, 40, 1, 24, 185, 187, 36].freeze
    SALT = 84493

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
