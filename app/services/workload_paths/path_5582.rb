# frozen_string_literal: true

module WorkloadPaths
  class Path5582
    INDEX = 5582
    MODEL_OFFSETS = [123, 181, 14, 150, 16, 93].freeze
    SALT = 67088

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
