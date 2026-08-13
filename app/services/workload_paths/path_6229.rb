# frozen_string_literal: true

module WorkloadPaths
  class Path6229
    INDEX = 6229
    MODEL_OFFSETS = [6, 46, 150, 151, 115, 28, 195, 56, 45, 163].freeze
    SALT = 83289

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
