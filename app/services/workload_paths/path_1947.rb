# frozen_string_literal: true

module WorkloadPaths
  class Path1947
    INDEX = 1947
    MODEL_OFFSETS = [13, 79, 9, 131, 146, 162, 189, 65, 195, 124, 40, 97].freeze
    SALT = 67060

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
