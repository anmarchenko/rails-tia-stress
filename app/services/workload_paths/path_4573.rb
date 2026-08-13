# frozen_string_literal: true

module WorkloadPaths
  class Path4573
    INDEX = 4573
    MODEL_OFFSETS = [159, 57, 172, 110, 48, 56, 120, 85, 72, 62].freeze
    SALT = 52233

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
