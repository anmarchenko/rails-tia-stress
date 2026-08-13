# frozen_string_literal: true

module WorkloadPaths
  class Path2578
    INDEX = 2578
    MODEL_OFFSETS = [145, 37, 58, 89, 36, 177, 100].freeze
    SALT = 93535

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
