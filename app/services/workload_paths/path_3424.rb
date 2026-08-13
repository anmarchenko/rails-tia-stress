# frozen_string_literal: true

module WorkloadPaths
  class Path3424
    INDEX = 3424
    MODEL_OFFSETS = [95, 76, 93, 10, 151, 23, 14, 149].freeze
    SALT = 91503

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
