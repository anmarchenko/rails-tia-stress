# frozen_string_literal: true

module WorkloadPaths
  class Path5586
    INDEX = 5586
    MODEL_OFFSETS = [185, 5, 90, 32, 178, 106, 115, 134].freeze
    SALT = 84973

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
