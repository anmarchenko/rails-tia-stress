# frozen_string_literal: true

module WorkloadPaths
  class Path3686
    INDEX = 3686
    MODEL_OFFSETS = [11, 127, 129, 15, 45, 178, 85, 23, 96, 88].freeze
    SALT = 94094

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
