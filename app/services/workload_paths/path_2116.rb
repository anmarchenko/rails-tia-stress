# frozen_string_literal: true

module WorkloadPaths
  class Path2116
    INDEX = 2116
    MODEL_OFFSETS = [184, 34, 186, 32, 129, 124, 27, 115, 169, 102, 143, 100].freeze
    SALT = 23556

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
