# frozen_string_literal: true

module WorkloadPaths
  class Path1647
    INDEX = 1647
    MODEL_OFFSETS = [46, 111, 168, 194, 178, 107, 26, 132, 55, 92, 106, 146].freeze
    SALT = 47951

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
