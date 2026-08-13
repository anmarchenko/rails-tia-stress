# frozen_string_literal: true

module WorkloadPaths
  class Path0655
    INDEX = 655
    MODEL_OFFSETS = [63, 27, 150, 60, 124, 95, 54, 30, 15].freeze
    SALT = 94705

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
