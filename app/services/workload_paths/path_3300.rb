# frozen_string_literal: true

module WorkloadPaths
  class Path3300
    INDEX = 3300
    MODEL_OFFSETS = [174, 37, 99, 171, 86, 83, 113].freeze
    SALT = 39142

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
