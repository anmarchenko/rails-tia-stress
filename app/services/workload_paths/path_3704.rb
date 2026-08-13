# frozen_string_literal: true

module WorkloadPaths
  class Path3704
    INDEX = 3704
    MODEL_OFFSETS = [142, 166, 194, 67, 175, 103, 134, 75, 155].freeze
    SALT = 26367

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
