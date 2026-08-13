# frozen_string_literal: true

module WorkloadPaths
  class Path2814
    INDEX = 2814
    MODEL_OFFSETS = [123, 31, 167, 161, 13, 138, 158, 99, 56, 16].freeze
    SALT = 50560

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
