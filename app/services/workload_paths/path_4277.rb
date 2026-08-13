# frozen_string_literal: true

module WorkloadPaths
  class Path4277
    INDEX = 4277
    MODEL_OFFSETS = [172, 174, 91, 15, 197, 82, 18, 159, 20, 76, 193, 189].freeze
    SALT = 59987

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
