# frozen_string_literal: true

module WorkloadPaths
  class Path1548
    INDEX = 1548
    MODEL_OFFSETS = [7, 132, 46, 34, 102, 147].freeze
    SALT = 51062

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
