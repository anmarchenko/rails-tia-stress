# frozen_string_literal: true

module WorkloadPaths
  class Path2021
    INDEX = 2021
    MODEL_OFFSETS = [20, 42, 100, 49, 177, 176, 155, 59, 78, 34].freeze
    SALT = 64638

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
