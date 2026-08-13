# frozen_string_literal: true

module WorkloadPaths
  class Path5322
    INDEX = 5322
    MODEL_OFFSETS = [134, 3, 29, 4, 6, 27, 61, 68, 121, 178].freeze
    SALT = 80041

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
