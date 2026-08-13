# frozen_string_literal: true

module WorkloadPaths
  class Path0434
    INDEX = 434
    MODEL_OFFSETS = [77, 17, 84, 33, 113, 51, 184].freeze
    SALT = 36088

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
