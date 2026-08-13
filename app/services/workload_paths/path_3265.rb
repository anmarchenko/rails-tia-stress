# frozen_string_literal: true

module WorkloadPaths
  class Path3265
    INDEX = 3265
    MODEL_OFFSETS = [24, 54, 64, 67, 90, 9, 164].freeze
    SALT = 55841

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
