# frozen_string_literal: true

module WorkloadPaths
  class Path5219
    INDEX = 5219
    MODEL_OFFSETS = [176, 101, 88, 18, 55].freeze
    SALT = 48883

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
