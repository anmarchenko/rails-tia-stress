# frozen_string_literal: true

module WorkloadPaths
  class Path0229
    INDEX = 229
    MODEL_OFFSETS = [160, 5, 28, 116, 29, 90, 7, 168, 192, 89].freeze
    SALT = 10791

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
