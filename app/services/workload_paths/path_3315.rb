# frozen_string_literal: true

module WorkloadPaths
  class Path3315
    INDEX = 3315
    MODEL_OFFSETS = [61, 102, 179, 120, 72, 114, 49, 128, 194, 99].freeze
    SALT = 93835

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
