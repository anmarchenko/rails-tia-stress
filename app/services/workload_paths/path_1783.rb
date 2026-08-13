# frozen_string_literal: true

module WorkloadPaths
  class Path1783
    INDEX = 1783
    MODEL_OFFSETS = [27, 182, 176, 124, 7, 163, 111, 35, 137, 109, 9, 90].freeze
    SALT = 38253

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
