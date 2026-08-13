# frozen_string_literal: true

module WorkloadPaths
  class Path2733
    INDEX = 2733
    MODEL_OFFSETS = [0, 64, 122, 132, 27, 169, 113, 160, 14, 181, 42].freeze
    SALT = 39964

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
