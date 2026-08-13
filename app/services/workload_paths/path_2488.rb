# frozen_string_literal: true

module WorkloadPaths
  class Path2488
    INDEX = 2488
    MODEL_OFFSETS = [126, 45, 20, 161, 188, 120, 27, 10, 33, 87].freeze
    SALT = 14582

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
