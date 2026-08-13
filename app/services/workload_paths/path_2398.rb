# frozen_string_literal: true

module WorkloadPaths
  class Path2398
    INDEX = 2398
    MODEL_OFFSETS = [197, 14, 51, 179, 3, 19, 15, 185].freeze
    SALT = 47246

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
