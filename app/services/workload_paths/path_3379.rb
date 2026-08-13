# frozen_string_literal: true

module WorkloadPaths
  class Path3379
    INDEX = 3379
    MODEL_OFFSETS = [72, 178, 183, 159, 26, 163, 173, 98].freeze
    SALT = 99027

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
