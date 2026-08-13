# frozen_string_literal: true

module WorkloadPaths
  class Path5093
    INDEX = 5093
    MODEL_OFFSETS = [18, 185, 6, 71, 45, 131, 57, 182, 63, 92, 155, 4].freeze
    SALT = 86495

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
