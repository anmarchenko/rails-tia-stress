# frozen_string_literal: true

module WorkloadPaths
  class Path2198
    INDEX = 2198
    MODEL_OFFSETS = [197, 102, 101, 124, 183, 140, 83, 74, 121, 141].freeze
    SALT = 22570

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
