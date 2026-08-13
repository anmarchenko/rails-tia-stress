# frozen_string_literal: true

module WorkloadPaths
  class Path2132
    INDEX = 2132
    MODEL_OFFSETS = [82, 118, 199, 48, 131, 106, 87, 111, 81, 63, 112, 25].freeze
    SALT = 25418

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
