# frozen_string_literal: true

module WorkloadPaths
  class Path1304
    INDEX = 1304
    MODEL_OFFSETS = [120, 64, 103, 85, 55, 73, 82, 94, 176].freeze
    SALT = 46938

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
