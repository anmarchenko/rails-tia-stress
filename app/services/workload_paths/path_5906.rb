# frozen_string_literal: true

module WorkloadPaths
  class Path5906
    INDEX = 5906
    MODEL_OFFSETS = [100, 39, 74, 105, 62, 96, 53, 88].freeze
    SALT = 52797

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
