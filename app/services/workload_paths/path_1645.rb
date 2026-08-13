# frozen_string_literal: true

module WorkloadPaths
  class Path1645
    INDEX = 1645
    MODEL_OFFSETS = [95, 23, 189, 193, 82, 145, 44].freeze
    SALT = 92411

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
