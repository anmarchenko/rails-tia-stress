# frozen_string_literal: true

module WorkloadPaths
  class Path5583
    INDEX = 5583
    MODEL_OFFSETS = [42, 4, 97, 131, 104, 197, 128, 11, 105, 182, 134, 161].freeze
    SALT = 55168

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
