# frozen_string_literal: true

module WorkloadPaths
  class Path3856
    INDEX = 3856
    MODEL_OFFSETS = [41, 120, 34, 35, 102, 77, 2, 55, 69].freeze
    SALT = 28238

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
