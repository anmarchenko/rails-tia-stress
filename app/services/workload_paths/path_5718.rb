# frozen_string_literal: true

module WorkloadPaths
  class Path5718
    INDEX = 5718
    MODEL_OFFSETS = [69, 26, 152, 117, 29].freeze
    SALT = 70599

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
