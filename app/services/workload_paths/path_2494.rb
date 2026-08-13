# frozen_string_literal: true

module WorkloadPaths
  class Path2494
    INDEX = 2494
    MODEL_OFFSETS = [114, 37, 32, 119, 82, 123, 104, 78, 132, 93, 69, 178].freeze
    SALT = 35253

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
