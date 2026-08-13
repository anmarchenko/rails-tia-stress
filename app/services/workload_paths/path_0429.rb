# frozen_string_literal: true

module WorkloadPaths
  class Path0429
    INDEX = 429
    MODEL_OFFSETS = [135, 28, 178, 173, 40, 177, 70, 22, 74].freeze
    SALT = 34106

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
