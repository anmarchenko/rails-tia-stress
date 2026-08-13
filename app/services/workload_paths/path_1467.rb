# frozen_string_literal: true

module WorkloadPaths
  class Path1467
    INDEX = 1467
    MODEL_OFFSETS = [159, 66, 48, 122, 55, 145, 185, 187].freeze
    SALT = 14557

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
