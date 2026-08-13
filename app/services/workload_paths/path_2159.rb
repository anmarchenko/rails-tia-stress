# frozen_string_literal: true

module WorkloadPaths
  class Path2159
    INDEX = 2159
    MODEL_OFFSETS = [90, 165, 158, 107, 155].freeze
    SALT = 37213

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
