# frozen_string_literal: true

module WorkloadPaths
  class Path0215
    INDEX = 215
    MODEL_OFFSETS = [87, 14, 183, 30].freeze
    SALT = 58873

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
