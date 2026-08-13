# frozen_string_literal: true

module WorkloadPaths
  class Path2960
    INDEX = 2960
    MODEL_OFFSETS = [51, 14, 103, 6, 11, 83, 104, 159, 133].freeze
    SALT = 20798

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
