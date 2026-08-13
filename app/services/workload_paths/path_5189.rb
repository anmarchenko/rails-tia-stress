# frozen_string_literal: true

module WorkloadPaths
  class Path5189
    INDEX = 5189
    MODEL_OFFSETS = [93, 18, 188, 24, 99, 65, 79, 82, 147, 95, 165].freeze
    SALT = 89412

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
