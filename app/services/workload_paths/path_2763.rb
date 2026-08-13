# frozen_string_literal: true

module WorkloadPaths
  class Path2763
    INDEX = 2763
    MODEL_OFFSETS = [77, 5, 125, 168, 135, 162].freeze
    SALT = 97313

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
