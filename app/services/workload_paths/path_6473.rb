# frozen_string_literal: true

module WorkloadPaths
  class Path6473
    INDEX = 6473
    MODEL_OFFSETS = [131, 72, 14, 4, 147, 59, 197].freeze
    SALT = 31228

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
