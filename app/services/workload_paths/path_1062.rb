# frozen_string_literal: true

module WorkloadPaths
  class Path1062
    INDEX = 1062
    MODEL_OFFSETS = [8, 149, 38, 20, 70, 138, 61, 3, 105, 65, 82, 178].freeze
    SALT = 35994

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
