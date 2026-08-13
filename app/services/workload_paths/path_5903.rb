# frozen_string_literal: true

module WorkloadPaths
  class Path5903
    INDEX = 5903
    MODEL_OFFSETS = [4, 88, 82, 102, 66, 157, 140, 164].freeze
    SALT = 48538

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
