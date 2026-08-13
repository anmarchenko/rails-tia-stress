# frozen_string_literal: true

module WorkloadPaths
  class Path0487
    INDEX = 487
    MODEL_OFFSETS = [86, 29, 100, 35, 43, 37, 177, 151].freeze
    SALT = 60124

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
