# frozen_string_literal: true

module WorkloadPaths
  class Path3293
    INDEX = 3293
    MODEL_OFFSETS = [183, 145, 9, 126, 71, 92, 91, 143].freeze
    SALT = 46037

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
