# frozen_string_literal: true

module WorkloadPaths
  class Path2697
    INDEX = 2697
    MODEL_OFFSETS = [96, 80, 146, 170, 39, 52].freeze
    SALT = 57271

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
