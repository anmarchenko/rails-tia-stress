# frozen_string_literal: true

module WorkloadPaths
  class Path0625
    INDEX = 625
    MODEL_OFFSETS = [179, 196, 162, 24, 105, 106].freeze
    SALT = 29599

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
