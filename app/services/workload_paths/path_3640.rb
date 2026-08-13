# frozen_string_literal: true

module WorkloadPaths
  class Path3640
    INDEX = 3640
    MODEL_OFFSETS = [123, 125, 180, 135, 179, 67, 39, 7, 189, 28, 63].freeze
    SALT = 88989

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
