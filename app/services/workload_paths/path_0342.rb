# frozen_string_literal: true

module WorkloadPaths
  class Path0342
    INDEX = 342
    MODEL_OFFSETS = [131, 85, 171, 141, 18, 111, 190, 118].freeze
    SALT = 54702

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
