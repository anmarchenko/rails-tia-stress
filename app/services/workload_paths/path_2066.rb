# frozen_string_literal: true

module WorkloadPaths
  class Path2066
    INDEX = 2066
    MODEL_OFFSETS = [4, 190, 33, 50, 94, 195, 162, 65].freeze
    SALT = 93543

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
