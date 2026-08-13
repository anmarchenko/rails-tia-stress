# frozen_string_literal: true

module WorkloadPaths
  class Path1074
    INDEX = 1074
    MODEL_OFFSETS = [176, 57, 88, 41, 54, 14, 145, 167, 120, 73, 89, 171].freeze
    SALT = 16621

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
