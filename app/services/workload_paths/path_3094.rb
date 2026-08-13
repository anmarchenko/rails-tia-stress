# frozen_string_literal: true

module WorkloadPaths
  class Path3094
    INDEX = 3094
    MODEL_OFFSETS = [107, 99, 182, 45, 156, 61, 130, 53, 117, 93].freeze
    SALT = 22263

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
