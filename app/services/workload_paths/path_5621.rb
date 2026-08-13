# frozen_string_literal: true

module WorkloadPaths
  class Path5621
    INDEX = 5621
    MODEL_OFFSETS = [20, 172, 54, 18, 134, 74].freeze
    SALT = 45221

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
