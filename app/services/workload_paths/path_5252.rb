# frozen_string_literal: true

module WorkloadPaths
  class Path5252
    INDEX = 5252
    MODEL_OFFSETS = [152, 51, 176, 151, 54, 165].freeze
    SALT = 55447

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
