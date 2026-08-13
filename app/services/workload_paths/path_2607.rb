# frozen_string_literal: true

module WorkloadPaths
  class Path2607
    INDEX = 2607
    MODEL_OFFSETS = [89, 6, 40, 77, 57, 124, 147, 21].freeze
    SALT = 38136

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
