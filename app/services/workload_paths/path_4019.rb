# frozen_string_literal: true

module WorkloadPaths
  class Path4019
    INDEX = 4019
    MODEL_OFFSETS = [111, 42, 188, 147, 59, 92, 46, 194, 48, 64, 18].freeze
    SALT = 89765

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
