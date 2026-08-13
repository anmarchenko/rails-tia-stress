# frozen_string_literal: true

module WorkloadPaths
  class Path2719
    INDEX = 2719
    MODEL_OFFSETS = [111, 105, 153, 44, 59, 118, 150, 62, 168, 137, 188, 185].freeze
    SALT = 92876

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
