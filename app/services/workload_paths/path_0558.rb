# frozen_string_literal: true

module WorkloadPaths
  class Path0558
    INDEX = 558
    MODEL_OFFSETS = [26, 162, 67, 189, 40, 65, 31, 134, 55, 64, 0, 157].freeze
    SALT = 38672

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
