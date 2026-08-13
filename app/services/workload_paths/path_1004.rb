# frozen_string_literal: true

module WorkloadPaths
  class Path1004
    INDEX = 1004
    MODEL_OFFSETS = [148, 160, 153, 166, 28, 3, 109, 159, 11, 141].freeze
    SALT = 44832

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
