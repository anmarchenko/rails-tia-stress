# frozen_string_literal: true

module WorkloadPaths
  class Path2722
    INDEX = 2722
    MODEL_OFFSETS = [2, 82, 7, 71, 106, 121, 131, 72, 61, 50, 188].freeze
    SALT = 12748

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
