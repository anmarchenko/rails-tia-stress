# frozen_string_literal: true

module WorkloadPaths
  class Path3342
    INDEX = 3342
    MODEL_OFFSETS = [160, 141, 128, 163, 73, 82, 92, 55].freeze
    SALT = 12329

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
