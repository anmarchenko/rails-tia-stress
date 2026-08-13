# frozen_string_literal: true

module WorkloadPaths
  class Path3592
    INDEX = 3592
    MODEL_OFFSETS = [157, 55, 44, 102, 5, 88, 191, 83, 194, 108].freeze
    SALT = 39710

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
