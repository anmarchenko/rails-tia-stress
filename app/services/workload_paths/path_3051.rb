# frozen_string_literal: true

module WorkloadPaths
  class Path3051
    INDEX = 3051
    MODEL_OFFSETS = [25, 57, 101, 151, 50, 38, 164, 115, 140, 118].freeze
    SALT = 10845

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
