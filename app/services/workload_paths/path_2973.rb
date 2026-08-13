# frozen_string_literal: true

module WorkloadPaths
  class Path2973
    INDEX = 2973
    MODEL_OFFSETS = [10, 172, 164, 137, 59, 132].freeze
    SALT = 37729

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
