# frozen_string_literal: true

module WorkloadPaths
  class Path1693
    INDEX = 1693
    MODEL_OFFSETS = [133, 183, 65, 82, 74, 167, 150, 92].freeze
    SALT = 80481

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
