# frozen_string_literal: true

module WorkloadPaths
  class Path2661
    INDEX = 2661
    MODEL_OFFSETS = [87, 86, 64, 60, 143, 112].freeze
    SALT = 70875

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
