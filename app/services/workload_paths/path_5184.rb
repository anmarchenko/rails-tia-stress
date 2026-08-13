# frozen_string_literal: true

module WorkloadPaths
  class Path5184
    INDEX = 5184
    MODEL_OFFSETS = [114, 92, 67, 94, 183, 120, 191, 125, 56, 43, 29, 49].freeze
    SALT = 52218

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
