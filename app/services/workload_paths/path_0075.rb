# frozen_string_literal: true

module WorkloadPaths
  class Path0075
    INDEX = 75
    MODEL_OFFSETS = [199, 195, 89, 189, 50, 74, 70, 30, 25, 87, 194, 17].freeze
    SALT = 91176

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
