# frozen_string_literal: true

module WorkloadPaths
  class Path1132
    INDEX = 1132
    MODEL_OFFSETS = [125, 139, 76, 110, 168, 113, 165, 131, 57].freeze
    SALT = 92516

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
