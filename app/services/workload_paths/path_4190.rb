# frozen_string_literal: true

module WorkloadPaths
  class Path4190
    INDEX = 4190
    MODEL_OFFSETS = [41, 100, 189, 92, 65].freeze
    SALT = 40997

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
