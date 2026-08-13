# frozen_string_literal: true

module WorkloadPaths
  class Path3077
    INDEX = 3077
    MODEL_OFFSETS = [94, 168, 136, 71, 77, 7, 76, 173].freeze
    SALT = 88783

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
