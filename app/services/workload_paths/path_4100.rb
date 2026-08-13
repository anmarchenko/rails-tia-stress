# frozen_string_literal: true

module WorkloadPaths
  class Path4100
    INDEX = 4100
    MODEL_OFFSETS = [131, 174, 99, 191, 129, 40, 120, 1, 137, 54, 175, 76].freeze
    SALT = 74947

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
