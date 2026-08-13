# frozen_string_literal: true

module WorkloadPaths
  class Path2659
    INDEX = 2659
    MODEL_OFFSETS = [69, 51, 58, 67, 199, 53, 2, 60, 176, 98].freeze
    SALT = 61821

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
