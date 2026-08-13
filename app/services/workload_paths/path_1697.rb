# frozen_string_literal: true

module WorkloadPaths
  class Path1697
    INDEX = 1697
    MODEL_OFFSETS = [115, 98, 96, 153, 100, 40, 120, 147, 5, 87].freeze
    SALT = 40631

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
