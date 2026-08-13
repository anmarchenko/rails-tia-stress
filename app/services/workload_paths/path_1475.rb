# frozen_string_literal: true

module WorkloadPaths
  class Path1475
    INDEX = 1475
    MODEL_OFFSETS = [111, 35, 52, 162, 74, 191, 106, 142, 76, 19].freeze
    SALT = 19392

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
