# frozen_string_literal: true

module WorkloadPaths
  class Path5229
    INDEX = 5229
    MODEL_OFFSETS = [110, 55, 98, 28, 3, 61, 104, 123, 162, 167, 103, 198].freeze
    SALT = 84119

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
