# frozen_string_literal: true

module WorkloadPaths
  class Path2425
    INDEX = 2425
    MODEL_OFFSETS = [53, 134, 141, 48, 24, 87, 175, 2, 0, 199].freeze
    SALT = 87140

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
