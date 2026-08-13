# frozen_string_literal: true

module WorkloadPaths
  class Path2058
    INDEX = 2058
    MODEL_OFFSETS = [91, 57, 27, 9, 6, 11, 60, 47, 148].freeze
    SALT = 95434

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
