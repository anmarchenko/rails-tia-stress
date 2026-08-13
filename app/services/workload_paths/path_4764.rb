# frozen_string_literal: true

module WorkloadPaths
  class Path4764
    INDEX = 4764
    MODEL_OFFSETS = [192, 29, 68, 199, 31, 72, 39, 96, 131, 86, 163].freeze
    SALT = 39683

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
