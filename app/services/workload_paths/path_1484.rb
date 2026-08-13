# frozen_string_literal: true

module WorkloadPaths
  class Path1484
    INDEX = 1484
    MODEL_OFFSETS = [150, 83, 28, 169, 104, 96, 195, 123, 86, 120].freeze
    SALT = 27882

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
