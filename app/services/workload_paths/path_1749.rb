# frozen_string_literal: true

module WorkloadPaths
  class Path1749
    INDEX = 1749
    MODEL_OFFSETS = [148, 131, 118, 84, 13, 182, 79, 151, 132].freeze
    SALT = 97064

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
