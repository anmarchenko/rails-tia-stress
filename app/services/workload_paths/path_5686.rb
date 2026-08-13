# frozen_string_literal: true

module WorkloadPaths
  class Path5686
    INDEX = 5686
    MODEL_OFFSETS = [30, 131, 53, 0, 85, 64, 62, 146, 63, 103].freeze
    SALT = 18108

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
