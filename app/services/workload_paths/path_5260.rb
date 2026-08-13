# frozen_string_literal: true

module WorkloadPaths
  class Path5260
    INDEX = 5260
    MODEL_OFFSETS = [130, 59, 183, 52, 32, 90, 195, 163, 154, 57].freeze
    SALT = 59377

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
