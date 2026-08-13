# frozen_string_literal: true

module WorkloadPaths
  class Path1664
    INDEX = 1664
    MODEL_OFFSETS = [140, 66, 138, 63, 58, 103, 178].freeze
    SALT = 90247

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
