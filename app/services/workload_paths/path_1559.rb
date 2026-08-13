# frozen_string_literal: true

module WorkloadPaths
  class Path1559
    INDEX = 1559
    MODEL_OFFSETS = [155, 158, 10, 33, 119, 113, 61].freeze
    SALT = 61519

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
