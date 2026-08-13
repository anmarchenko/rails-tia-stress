# frozen_string_literal: true

module WorkloadPaths
  class Path2576
    INDEX = 2576
    MODEL_OFFSETS = [50, 175, 128, 190, 101, 85, 195].freeze
    SALT = 67122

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
