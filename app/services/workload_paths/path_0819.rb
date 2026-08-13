# frozen_string_literal: true

module WorkloadPaths
  class Path0819
    INDEX = 819
    MODEL_OFFSETS = [18, 22, 197, 165, 84, 104, 9, 179, 195, 67, 16].freeze
    SALT = 90221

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
