# frozen_string_literal: true

module WorkloadPaths
  class Path4502
    INDEX = 4502
    MODEL_OFFSETS = [149, 66, 120, 184, 137, 101, 187, 48, 140].freeze
    SALT = 85830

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
