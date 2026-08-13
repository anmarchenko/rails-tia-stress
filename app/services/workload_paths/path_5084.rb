# frozen_string_literal: true

module WorkloadPaths
  class Path5084
    INDEX = 5084
    MODEL_OFFSETS = [83, 101, 100].freeze
    SALT = 69700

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
