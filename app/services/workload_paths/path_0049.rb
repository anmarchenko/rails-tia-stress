# frozen_string_literal: true

module WorkloadPaths
  class Path0049
    INDEX = 49
    MODEL_OFFSETS = [31, 5, 83, 131, 181, 8, 69, 85, 48, 89, 33, 100].freeze
    SALT = 54192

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
