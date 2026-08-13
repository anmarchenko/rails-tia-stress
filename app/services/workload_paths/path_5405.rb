# frozen_string_literal: true

module WorkloadPaths
  class Path5405
    INDEX = 5405
    MODEL_OFFSETS = [97, 101, 74, 38, 0, 62, 4, 188].freeze
    SALT = 67469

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
