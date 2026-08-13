# frozen_string_literal: true

module WorkloadPaths
  class Path3425
    INDEX = 3425
    MODEL_OFFSETS = [128, 194, 89, 143, 106, 176, 167, 24, 183].freeze
    SALT = 34865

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
