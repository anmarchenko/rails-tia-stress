# frozen_string_literal: true

module WorkloadPaths
  class Path1669
    INDEX = 1669
    MODEL_OFFSETS = [106, 25, 138, 86, 162, 90, 68, 17, 80, 12].freeze
    SALT = 93552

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
