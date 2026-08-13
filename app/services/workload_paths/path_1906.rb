# frozen_string_literal: true

module WorkloadPaths
  class Path1906
    INDEX = 1906
    MODEL_OFFSETS = [154, 52, 12, 177, 105, 141, 119, 132, 96, 33, 49, 55].freeze
    SALT = 59776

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
