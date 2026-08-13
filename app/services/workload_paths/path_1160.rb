# frozen_string_literal: true

module WorkloadPaths
  class Path1160
    INDEX = 1160
    MODEL_OFFSETS = [133, 63, 106, 132, 31, 159, 176, 58, 156, 5, 128, 29].freeze
    SALT = 74338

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
