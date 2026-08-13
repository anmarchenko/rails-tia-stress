# frozen_string_literal: true

module WorkloadPaths
  class Path0698
    INDEX = 698
    MODEL_OFFSETS = [147, 64, 35, 23, 97, 168, 61, 90].freeze
    SALT = 86143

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
