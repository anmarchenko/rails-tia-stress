# frozen_string_literal: true

module WorkloadPaths
  class Path2255
    INDEX = 2255
    MODEL_OFFSETS = [88, 46, 32, 156, 54, 85, 105, 82, 39, 80, 95].freeze
    SALT = 11893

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
