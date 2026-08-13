# frozen_string_literal: true

module WorkloadPaths
  class Path5214
    INDEX = 5214
    MODEL_OFFSETS = [176, 88, 45, 49, 109, 151, 158, 13].freeze
    SALT = 52119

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
