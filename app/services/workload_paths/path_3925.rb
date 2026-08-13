# frozen_string_literal: true

module WorkloadPaths
  class Path3925
    INDEX = 3925
    MODEL_OFFSETS = [81, 168, 124, 152, 84].freeze
    SALT = 32955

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
