# frozen_string_literal: true

module WorkloadPaths
  class Path1404
    INDEX = 1404
    MODEL_OFFSETS = [67, 23, 187, 172, 193, 3, 101, 161, 156].freeze
    SALT = 35631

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
