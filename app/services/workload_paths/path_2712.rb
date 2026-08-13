# frozen_string_literal: true

module WorkloadPaths
  class Path2712
    INDEX = 2712
    MODEL_OFFSETS = [168, 111, 86, 94, 50, 28, 102, 95, 19, 59, 170, 0].freeze
    SALT = 84357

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
