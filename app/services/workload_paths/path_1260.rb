# frozen_string_literal: true

module WorkloadPaths
  class Path1260
    INDEX = 1260
    MODEL_OFFSETS = [158, 189, 104, 185, 121, 59, 193, 32].freeze
    SALT = 26874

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
