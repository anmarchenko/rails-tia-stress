# frozen_string_literal: true

module WorkloadPaths
  class Path6237
    INDEX = 6237
    MODEL_OFFSETS = [36, 121, 56, 197, 96, 188, 176, 14, 10, 160].freeze
    SALT = 76347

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
