# frozen_string_literal: true

module WorkloadPaths
  class Path3287
    INDEX = 3287
    MODEL_OFFSETS = [160, 42, 11, 18, 75, 86, 177, 156, 88].freeze
    SALT = 60298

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
