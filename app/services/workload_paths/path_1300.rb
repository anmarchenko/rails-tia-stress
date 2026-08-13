# frozen_string_literal: true

module WorkloadPaths
  class Path1300
    INDEX = 1300
    MODEL_OFFSETS = [99, 87, 128, 42, 82, 13, 63, 97, 102, 137, 164, 98].freeze
    SALT = 97210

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
