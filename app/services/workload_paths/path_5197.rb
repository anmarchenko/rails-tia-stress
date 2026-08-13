# frozen_string_literal: true

module WorkloadPaths
  class Path5197
    INDEX = 5197
    MODEL_OFFSETS = [148, 165, 196, 146, 140, 91, 14, 50, 155, 105, 166, 171].freeze
    SALT = 79481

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
