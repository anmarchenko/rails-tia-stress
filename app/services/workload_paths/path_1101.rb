# frozen_string_literal: true

module WorkloadPaths
  class Path1101
    INDEX = 1101
    MODEL_OFFSETS = [11, 57, 97, 183, 125, 100, 195].freeze
    SALT = 81255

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
