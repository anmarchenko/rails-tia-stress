# frozen_string_literal: true

module WorkloadPaths
  class Path0073
    INDEX = 73
    MODEL_OFFSETS = [77, 197, 190, 135, 79, 65, 150, 72].freeze
    SALT = 52533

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
