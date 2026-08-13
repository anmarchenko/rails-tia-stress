# frozen_string_literal: true

module WorkloadPaths
  class Path2892
    INDEX = 2892
    MODEL_OFFSETS = [151, 91, 113, 158, 193, 69, 152, 79, 30, 189].freeze
    SALT = 73862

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
