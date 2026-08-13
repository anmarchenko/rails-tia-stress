# frozen_string_literal: true

module WorkloadPaths
  class Path2550
    INDEX = 2550
    MODEL_OFFSETS = [22, 11, 25, 149, 107, 91, 3, 84, 16, 127, 184].freeze
    SALT = 45011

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
