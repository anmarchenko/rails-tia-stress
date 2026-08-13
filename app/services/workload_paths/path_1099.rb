# frozen_string_literal: true

module WorkloadPaths
  class Path1099
    INDEX = 1099
    MODEL_OFFSETS = [185, 25, 175, 38, 15, 50, 98].freeze
    SALT = 26592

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
