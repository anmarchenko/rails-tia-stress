# frozen_string_literal: true

module WorkloadPaths
  class Path0007
    INDEX = 7
    MODEL_OFFSETS = [184, 41, 6, 176, 90, 83, 68, 135].freeze
    SALT = 71930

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
