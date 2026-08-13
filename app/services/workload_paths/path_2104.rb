# frozen_string_literal: true

module WorkloadPaths
  class Path2104
    INDEX = 2104
    MODEL_OFFSETS = [103, 121, 107, 98, 183, 159, 182, 96, 56, 126, 77, 30].freeze
    SALT = 60048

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
