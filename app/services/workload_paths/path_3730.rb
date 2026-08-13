# frozen_string_literal: true

module WorkloadPaths
  class Path3730
    INDEX = 3730
    MODEL_OFFSETS = [77, 41, 48, 30, 98, 21, 128, 129, 22, 157].freeze
    SALT = 35174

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
