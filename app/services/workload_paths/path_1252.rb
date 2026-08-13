# frozen_string_literal: true

module WorkloadPaths
  class Path1252
    INDEX = 1252
    MODEL_OFFSETS = [188, 125, 67, 51, 168, 12, 55].freeze
    SALT = 88583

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
