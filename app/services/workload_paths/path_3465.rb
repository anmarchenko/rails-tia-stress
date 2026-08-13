# frozen_string_literal: true

module WorkloadPaths
  class Path3465
    INDEX = 3465
    MODEL_OFFSETS = [91, 155, 141, 7, 59, 58, 63, 195, 90, 64, 182, 17].freeze
    SALT = 47238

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
