# frozen_string_literal: true

module WorkloadPaths
  class Path5874
    INDEX = 5874
    MODEL_OFFSETS = [73, 2, 144, 32].freeze
    SALT = 56662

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
