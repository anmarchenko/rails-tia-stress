# frozen_string_literal: true

module WorkloadPaths
  class Path2382
    INDEX = 2382
    MODEL_OFFSETS = [57, 64, 181, 125, 197, 186, 141, 47, 193, 41, 138].freeze
    SALT = 80210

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
