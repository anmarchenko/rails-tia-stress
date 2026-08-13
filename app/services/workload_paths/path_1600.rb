# frozen_string_literal: true

module WorkloadPaths
  class Path1600
    INDEX = 1600
    MODEL_OFFSETS = [199, 195, 158, 166, 133].freeze
    SALT = 43087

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
