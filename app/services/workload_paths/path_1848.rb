# frozen_string_literal: true

module WorkloadPaths
  class Path1848
    INDEX = 1848
    MODEL_OFFSETS = [47, 180, 56, 48, 9, 84, 72, 68, 61].freeze
    SALT = 96434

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
