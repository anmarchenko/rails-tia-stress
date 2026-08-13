# frozen_string_literal: true

module WorkloadPaths
  class Path3645
    INDEX = 3645
    MODEL_OFFSETS = [47, 99, 46, 8, 79, 181, 194, 48, 144, 163, 149, 44].freeze
    SALT = 81308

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
