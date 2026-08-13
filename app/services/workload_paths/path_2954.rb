# frozen_string_literal: true

module WorkloadPaths
  class Path2954
    INDEX = 2954
    MODEL_OFFSETS = [125, 131, 25, 75, 30, 19, 153, 107, 78, 137, 179, 84].freeze
    SALT = 18965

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
