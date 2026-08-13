# frozen_string_literal: true

module WorkloadPaths
  class Path5126
    INDEX = 5126
    MODEL_OFFSETS = [66, 130, 11, 78, 187, 184, 125, 194, 43].freeze
    SALT = 98313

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
