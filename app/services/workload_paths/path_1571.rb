# frozen_string_literal: true

module WorkloadPaths
  class Path1571
    INDEX = 1571
    MODEL_OFFSETS = [88, 170, 174, 99, 109, 123, 135, 77, 38].freeze
    SALT = 56285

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
