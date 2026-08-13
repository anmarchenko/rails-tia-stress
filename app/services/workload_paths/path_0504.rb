# frozen_string_literal: true

module WorkloadPaths
  class Path0504
    INDEX = 504
    MODEL_OFFSETS = [41, 166, 159, 0, 127, 103, 149, 183].freeze
    SALT = 51304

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
