# frozen_string_literal: true

module WorkloadPaths
  class Path3527
    INDEX = 3527
    MODEL_OFFSETS = [167, 110, 126, 149, 91, 66, 31].freeze
    SALT = 37271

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
