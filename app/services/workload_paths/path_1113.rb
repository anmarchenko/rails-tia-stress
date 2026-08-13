# frozen_string_literal: true

module WorkloadPaths
  class Path1113
    INDEX = 1113
    MODEL_OFFSETS = [108, 165, 112, 132, 71, 25, 94, 141, 11, 29].freeze
    SALT = 47741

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
