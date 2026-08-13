# frozen_string_literal: true

module WorkloadPaths
  class Path1023
    INDEX = 1023
    MODEL_OFFSETS = [10, 137, 22, 143, 148, 53, 77, 150, 149, 5, 183, 2].freeze
    SALT = 79364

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
