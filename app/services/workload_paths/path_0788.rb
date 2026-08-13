# frozen_string_literal: true

module WorkloadPaths
  class Path0788
    INDEX = 788
    MODEL_OFFSETS = [149, 187, 115, 194, 88, 75, 103, 99, 123, 18].freeze
    SALT = 75737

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
