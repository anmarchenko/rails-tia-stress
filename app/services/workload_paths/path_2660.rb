# frozen_string_literal: true

module WorkloadPaths
  class Path2660
    INDEX = 2660
    MODEL_OFFSETS = [102, 164, 152, 59, 15, 155].freeze
    SALT = 44634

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
