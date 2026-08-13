# frozen_string_literal: true

module WorkloadPaths
  class Path2390
    INDEX = 2390
    MODEL_OFFSETS = [189, 177, 30, 64, 29, 107, 100, 20, 97].freeze
    SALT = 89700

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
