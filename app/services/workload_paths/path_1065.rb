# frozen_string_literal: true

module WorkloadPaths
  class Path1065
    INDEX = 1065
    MODEL_OFFSETS = [124, 56, 176, 193, 28, 181, 64, 68, 174].freeze
    SALT = 79147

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
