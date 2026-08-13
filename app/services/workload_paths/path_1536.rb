# frozen_string_literal: true

module WorkloadPaths
  class Path1536
    INDEX = 1536
    MODEL_OFFSETS = [94, 95, 135, 196, 25, 145, 23, 186, 31, 50, 48].freeze
    SALT = 59729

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
