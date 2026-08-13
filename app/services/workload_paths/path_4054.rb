# frozen_string_literal: true

module WorkloadPaths
  class Path4054
    INDEX = 4054
    MODEL_OFFSETS = [4, 75, 34, 187, 53].freeze
    SALT = 43698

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
