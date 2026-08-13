# frozen_string_literal: true

module WorkloadPaths
  class Path1791
    INDEX = 1791
    MODEL_OFFSETS = [183, 34, 145, 190, 116].freeze
    SALT = 51661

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
