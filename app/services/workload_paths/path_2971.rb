# frozen_string_literal: true

module WorkloadPaths
  class Path2971
    INDEX = 2971
    MODEL_OFFSETS = [17, 0, 78, 30, 185, 31, 170, 195, 62, 183, 20].freeze
    SALT = 51114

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
