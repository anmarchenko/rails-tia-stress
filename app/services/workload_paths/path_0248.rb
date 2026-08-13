# frozen_string_literal: true

module WorkloadPaths
  class Path0248
    INDEX = 248
    MODEL_OFFSETS = [79, 143, 138, 69, 167, 43, 47, 34, 129, 101].freeze
    SALT = 31014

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
