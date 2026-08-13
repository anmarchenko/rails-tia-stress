# frozen_string_literal: true

module WorkloadPaths
  class Path5535
    INDEX = 5535
    MODEL_OFFSETS = [107, 45, 103, 135, 1, 181, 105, 90, 25, 134].freeze
    SALT = 57295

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
