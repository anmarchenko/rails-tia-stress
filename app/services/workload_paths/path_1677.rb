# frozen_string_literal: true

module WorkloadPaths
  class Path1677
    INDEX = 1677
    MODEL_OFFSETS = [80, 27, 11, 165, 88, 60, 186, 138, 76].freeze
    SALT = 56433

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
