# frozen_string_literal: true

module WorkloadPaths
  class Path5350
    INDEX = 5350
    MODEL_OFFSETS = [197, 33, 149, 145, 64, 57, 174, 5, 127].freeze
    SALT = 54639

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
