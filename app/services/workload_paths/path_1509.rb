# frozen_string_literal: true

module WorkloadPaths
  class Path1509
    INDEX = 1509
    MODEL_OFFSETS = [58, 111, 24, 108, 107, 9, 195, 53, 197, 65].freeze
    SALT = 45989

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
