# frozen_string_literal: true

module WorkloadPaths
  class Path3338
    INDEX = 3338
    MODEL_OFFSETS = [168, 6, 25, 81, 28, 182, 137].freeze
    SALT = 45812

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
