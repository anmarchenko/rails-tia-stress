# frozen_string_literal: true

module WorkloadPaths
  class Path2699
    INDEX = 2699
    MODEL_OFFSETS = [68, 189, 122, 185, 46, 98, 194, 88, 192, 14, 15].freeze
    SALT = 72568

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
