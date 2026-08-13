# frozen_string_literal: true

module WorkloadPaths
  class Path1311
    INDEX = 1311
    MODEL_OFFSETS = [110, 54, 80, 152, 197].freeze
    SALT = 82224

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
