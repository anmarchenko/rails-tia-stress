# frozen_string_literal: true

module WorkloadPaths
  class Path1136
    INDEX = 1136
    MODEL_OFFSETS = [74, 59, 135, 89, 118, 162].freeze
    SALT = 69703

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
