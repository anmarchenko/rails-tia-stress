# frozen_string_literal: true

module WorkloadPaths
  class Path1505
    INDEX = 1505
    MODEL_OFFSETS = [27, 192, 104, 106, 154, 9, 38].freeze
    SALT = 18007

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
