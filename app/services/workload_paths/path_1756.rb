# frozen_string_literal: true

module WorkloadPaths
  class Path1756
    INDEX = 1756
    MODEL_OFFSETS = [163, 118, 127, 12, 1, 96, 155].freeze
    SALT = 33466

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
