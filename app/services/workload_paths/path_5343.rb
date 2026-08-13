# frozen_string_literal: true

module WorkloadPaths
  class Path5343
    INDEX = 5343
    MODEL_OFFSETS = [142, 7, 85, 110, 157, 26].freeze
    SALT = 77672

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
