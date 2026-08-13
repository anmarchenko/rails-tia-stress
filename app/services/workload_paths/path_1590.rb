# frozen_string_literal: true

module WorkloadPaths
  class Path1590
    INDEX = 1590
    MODEL_OFFSETS = [53, 155, 68, 189, 179, 56, 105, 108, 75].freeze
    SALT = 35369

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
