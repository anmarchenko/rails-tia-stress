# frozen_string_literal: true

module WorkloadPaths
  class Path1325
    INDEX = 1325
    MODEL_OFFSETS = [9, 69, 43, 24, 176, 188, 172, 124, 117].freeze
    SALT = 41033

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
