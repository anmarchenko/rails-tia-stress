# frozen_string_literal: true

module WorkloadPaths
  class Path1856
    INDEX = 1856
    MODEL_OFFSETS = [179, 44, 34, 109, 14, 146, 70, 55, 68, 130].freeze
    SALT = 41310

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
