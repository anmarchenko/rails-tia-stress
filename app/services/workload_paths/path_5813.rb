# frozen_string_literal: true

module WorkloadPaths
  class Path5813
    INDEX = 5813
    MODEL_OFFSETS = [29, 89, 62, 45, 71, 160, 179, 183, 189, 95, 12, 11].freeze
    SALT = 29257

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
