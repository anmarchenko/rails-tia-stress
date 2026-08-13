# frozen_string_literal: true

module WorkloadPaths
  class Path2145
    INDEX = 2145
    MODEL_OFFSETS = [40, 60, 199, 53, 124, 49, 66, 144, 125].freeze
    SALT = 28438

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
