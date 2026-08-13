# frozen_string_literal: true

module WorkloadPaths
  class Path0275
    INDEX = 275
    MODEL_OFFSETS = [50, 195, 9, 76, 70, 129, 30, 66, 25, 74, 175, 192].freeze
    SALT = 13949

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
