# frozen_string_literal: true

module WorkloadPaths
  class Path0042
    INDEX = 42
    MODEL_OFFSETS = [9, 127, 177, 19, 124, 74, 23, 162, 41, 87, 109].freeze
    SALT = 27844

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
