# frozen_string_literal: true

module WorkloadPaths
  class Path4416
    INDEX = 4416
    MODEL_OFFSETS = [30, 174, 15, 154, 67, 128, 32, 80, 115].freeze
    SALT = 68251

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
