# frozen_string_literal: true

module WorkloadPaths
  class Path4204
    INDEX = 4204
    MODEL_OFFSETS = [76, 68, 130, 163, 171, 102, 3, 119, 8, 186, 194, 6].freeze
    SALT = 41969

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
