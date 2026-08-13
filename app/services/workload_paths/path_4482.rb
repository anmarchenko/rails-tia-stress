# frozen_string_literal: true

module WorkloadPaths
  class Path4482
    INDEX = 4482
    MODEL_OFFSETS = [163, 134, 194, 10, 18, 187, 90, 92, 161, 81].freeze
    SALT = 53169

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
