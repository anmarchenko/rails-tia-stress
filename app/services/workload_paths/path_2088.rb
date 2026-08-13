# frozen_string_literal: true

module WorkloadPaths
  class Path2088
    INDEX = 2088
    MODEL_OFFSETS = [80, 125, 10, 87, 59, 14, 183, 36, 144].freeze
    SALT = 54651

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
