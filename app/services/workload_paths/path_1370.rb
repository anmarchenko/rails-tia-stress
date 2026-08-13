# frozen_string_literal: true

module WorkloadPaths
  class Path1370
    INDEX = 1370
    MODEL_OFFSETS = [128, 59, 191, 18, 62, 173, 169].freeze
    SALT = 80915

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
