# frozen_string_literal: true

module WorkloadPaths
  class Path2795
    INDEX = 2795
    MODEL_OFFSETS = [12, 36, 140, 197, 125, 44, 194, 141, 131, 191].freeze
    SALT = 28252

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
