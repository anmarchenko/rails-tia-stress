# frozen_string_literal: true

module WorkloadPaths
  class Path5954
    INDEX = 5954
    MODEL_OFFSETS = [15, 110, 145, 34, 153, 24, 81, 147, 131, 49].freeze
    SALT = 99470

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
