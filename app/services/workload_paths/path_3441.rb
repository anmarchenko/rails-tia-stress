# frozen_string_literal: true

module WorkloadPaths
  class Path3441
    INDEX = 3441
    MODEL_OFFSETS = [125, 108, 95, 86, 58, 138, 40, 89, 162, 121].freeze
    SALT = 98396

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
