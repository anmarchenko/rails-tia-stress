# frozen_string_literal: true

module WorkloadPaths
  class Path0800
    INDEX = 800
    MODEL_OFFSETS = [84, 155, 183, 11, 82, 199, 55, 138, 124, 108, 169].freeze
    SALT = 13133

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
