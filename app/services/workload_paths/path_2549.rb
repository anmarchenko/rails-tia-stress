# frozen_string_literal: true

module WorkloadPaths
  class Path2549
    INDEX = 2549
    MODEL_OFFSETS = [65, 155, 86, 152, 53, 100, 42, 148].freeze
    SALT = 28613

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
