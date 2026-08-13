# frozen_string_literal: true

module WorkloadPaths
  class Path3066
    INDEX = 3066
    MODEL_OFFSETS = [147, 30, 167, 146, 135, 65, 106].freeze
    SALT = 80167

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
