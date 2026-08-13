# frozen_string_literal: true

module WorkloadPaths
  class Path2567
    INDEX = 2567
    MODEL_OFFSETS = [181, 12, 166, 155, 154, 57].freeze
    SALT = 15116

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
