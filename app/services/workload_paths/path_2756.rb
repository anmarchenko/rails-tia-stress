# frozen_string_literal: true

module WorkloadPaths
  class Path2756
    INDEX = 2756
    MODEL_OFFSETS = [67, 151, 43, 137, 155, 183, 125].freeze
    SALT = 20093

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
