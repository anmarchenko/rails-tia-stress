# frozen_string_literal: true

module WorkloadPaths
  class Path4431
    INDEX = 4431
    MODEL_OFFSETS = [60, 104, 83, 87, 30, 118, 102, 150, 93].freeze
    SALT = 87772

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
