# frozen_string_literal: true

module WorkloadPaths
  class Path2439
    INDEX = 2439
    MODEL_OFFSETS = [58, 127, 13, 42, 86, 31, 38, 48].freeze
    SALT = 42634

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
