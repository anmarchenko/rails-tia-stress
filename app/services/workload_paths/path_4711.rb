# frozen_string_literal: true

module WorkloadPaths
  class Path4711
    INDEX = 4711
    MODEL_OFFSETS = [157, 80, 110, 194, 15, 10, 120, 129, 67, 16, 75].freeze
    SALT = 84863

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
