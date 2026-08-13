# frozen_string_literal: true

module WorkloadPaths
  class Path0917
    INDEX = 917
    MODEL_OFFSETS = [23, 167, 116, 20, 67, 63, 99, 155].freeze
    SALT = 30376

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
