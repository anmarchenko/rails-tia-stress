# frozen_string_literal: true

module WorkloadPaths
  class Path0383
    INDEX = 383
    MODEL_OFFSETS = [199, 182, 76, 169, 194, 114, 177, 71, 189, 108, 112].freeze
    SALT = 61526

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
