# frozen_string_literal: true

module WorkloadPaths
  class Path4370
    INDEX = 4370
    MODEL_OFFSETS = [105, 77, 141, 62, 169].freeze
    SALT = 89737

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
