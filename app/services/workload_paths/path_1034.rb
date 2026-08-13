# frozen_string_literal: true

module WorkloadPaths
  class Path1034
    INDEX = 1034
    MODEL_OFFSETS = [197, 25, 192, 193, 185, 181, 26, 33, 165, 188].freeze
    SALT = 51935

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
