# frozen_string_literal: true

module WorkloadPaths
  class Path3286
    INDEX = 3286
    MODEL_OFFSETS = [115, 91, 87, 179, 85].freeze
    SALT = 85872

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
