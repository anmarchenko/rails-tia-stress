# frozen_string_literal: true

module WorkloadPaths
  class Path1759
    INDEX = 1759
    MODEL_OFFSETS = [158, 103, 43, 109, 67, 91].freeze
    SALT = 23365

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
