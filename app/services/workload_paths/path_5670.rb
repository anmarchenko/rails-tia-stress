# frozen_string_literal: true

module WorkloadPaths
  class Path5670
    INDEX = 5670
    MODEL_OFFSETS = [7, 162, 8, 19, 69, 119, 134, 66, 155, 173, 169].freeze
    SALT = 57866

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
