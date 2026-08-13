# frozen_string_literal: true

module WorkloadPaths
  class Path4020
    INDEX = 4020
    MODEL_OFFSETS = [19, 175, 0, 37, 71, 75, 155, 150, 127, 104, 103, 29].freeze
    SALT = 47258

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
