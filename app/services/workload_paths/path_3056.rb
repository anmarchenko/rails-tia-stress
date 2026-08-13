# frozen_string_literal: true

module WorkloadPaths
  class Path3056
    INDEX = 3056
    MODEL_OFFSETS = [173, 32, 37, 36, 131, 47, 111, 55, 46, 54, 123, 90].freeze
    SALT = 45313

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
