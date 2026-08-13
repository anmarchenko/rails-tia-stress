# frozen_string_literal: true

module WorkloadPaths
  class Path5950
    INDEX = 5950
    MODEL_OFFSETS = [122, 183, 140, 168, 149, 139, 174, 24, 104].freeze
    SALT = 69195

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
