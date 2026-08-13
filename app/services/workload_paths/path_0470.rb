# frozen_string_literal: true

module WorkloadPaths
  class Path0470
    INDEX = 470
    MODEL_OFFSETS = [43, 116, 142, 73, 153, 92, 18, 16, 25, 69].freeze
    SALT = 66560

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
