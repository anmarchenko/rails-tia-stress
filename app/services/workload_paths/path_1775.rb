# frozen_string_literal: true

module WorkloadPaths
  class Path1775
    INDEX = 1775
    MODEL_OFFSETS = [174, 130, 29, 32, 178, 158, 183, 76].freeze
    SALT = 47107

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
