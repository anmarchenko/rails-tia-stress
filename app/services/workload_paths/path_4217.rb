# frozen_string_literal: true

module WorkloadPaths
  class Path4217
    INDEX = 4217
    MODEL_OFFSETS = [27, 12, 75, 69, 16, 31, 136, 144, 49].freeze
    SALT = 27210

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
