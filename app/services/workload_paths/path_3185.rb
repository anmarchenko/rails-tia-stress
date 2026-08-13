# frozen_string_literal: true

module WorkloadPaths
  class Path3185
    INDEX = 3185
    MODEL_OFFSETS = [124, 31, 6, 46, 169, 92, 184, 144, 67, 195, 95].freeze
    SALT = 32751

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
