# frozen_string_literal: true

module WorkloadPaths
  class Path3015
    INDEX = 3015
    MODEL_OFFSETS = [70, 118, 64, 14, 191, 32].freeze
    SALT = 78917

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
