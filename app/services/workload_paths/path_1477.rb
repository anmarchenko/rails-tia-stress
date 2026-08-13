# frozen_string_literal: true

module WorkloadPaths
  class Path1477
    INDEX = 1477
    MODEL_OFFSETS = [68, 76, 63, 11, 169, 47].freeze
    SALT = 61225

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
