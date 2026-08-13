# frozen_string_literal: true

module WorkloadPaths
  class Path1922
    INDEX = 1922
    MODEL_OFFSETS = [82, 3, 134, 190, 156, 129, 73, 43, 121, 162, 114, 105].freeze
    SALT = 12682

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
