# frozen_string_literal: true

module WorkloadPaths
  class Path0902
    INDEX = 902
    MODEL_OFFSETS = [117, 165, 18, 5, 45, 75, 21, 101, 0, 17].freeze
    SALT = 57179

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
