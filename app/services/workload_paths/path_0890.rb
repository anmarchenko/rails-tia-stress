# frozen_string_literal: true

module WorkloadPaths
  class Path0890
    INDEX = 890
    MODEL_OFFSETS = [99, 2, 89, 189, 119, 27, 0, 90, 176, 185].freeze
    SALT = 21942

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
