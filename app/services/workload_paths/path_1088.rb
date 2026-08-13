# frozen_string_literal: true

module WorkloadPaths
  class Path1088
    INDEX = 1088
    MODEL_OFFSETS = [89, 41, 7, 120, 61, 167, 87, 125].freeze
    SALT = 17988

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
