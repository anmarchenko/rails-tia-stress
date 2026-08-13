# frozen_string_literal: true

module WorkloadPaths
  class Path1843
    INDEX = 1843
    MODEL_OFFSETS = [132, 8, 135, 42, 115, 111, 54, 166, 163].freeze
    SALT = 99411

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
