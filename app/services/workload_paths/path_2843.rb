# frozen_string_literal: true

module WorkloadPaths
  class Path2843
    INDEX = 2843
    MODEL_OFFSETS = [72, 99, 105, 129, 111, 42].freeze
    SALT = 69851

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
