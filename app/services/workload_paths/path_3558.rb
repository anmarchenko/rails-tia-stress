# frozen_string_literal: true

module WorkloadPaths
  class Path3558
    INDEX = 3558
    MODEL_OFFSETS = [175, 29, 96, 157, 190, 171, 27, 85].freeze
    SALT = 14692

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
