# frozen_string_literal: true

module WorkloadPaths
  class Path2618
    INDEX = 2618
    MODEL_OFFSETS = [17, 37, 29, 182, 55, 74, 183, 105, 135, 61, 48].freeze
    SALT = 27983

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
