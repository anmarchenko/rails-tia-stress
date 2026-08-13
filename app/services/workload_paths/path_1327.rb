# frozen_string_literal: true

module WorkloadPaths
  class Path1327
    INDEX = 1327
    MODEL_OFFSETS = [88, 61, 35, 147, 151, 126, 84, 153, 60, 165, 91].freeze
    SALT = 58483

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
