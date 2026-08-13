# frozen_string_literal: true

module WorkloadPaths
  class Path4532
    INDEX = 4532
    MODEL_OFFSETS = [56, 148, 107, 95, 131, 162, 63, 115, 34, 86].freeze
    SALT = 80352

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
