# frozen_string_literal: true

module WorkloadPaths
  class Path1674
    INDEX = 1674
    MODEL_OFFSETS = [19, 102, 73, 84, 5, 37, 187, 49, 77].freeze
    SALT = 89453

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
