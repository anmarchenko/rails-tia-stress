# frozen_string_literal: true

module WorkloadPaths
  class Path3834
    INDEX = 3834
    MODEL_OFFSETS = [152, 33, 194, 166, 197, 7, 182, 140, 18, 104, 110, 137].freeze
    SALT = 89149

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
