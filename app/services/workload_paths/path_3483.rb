# frozen_string_literal: true

module WorkloadPaths
  class Path3483
    INDEX = 3483
    MODEL_OFFSETS = [50, 175, 123, 15, 5, 13, 100, 152, 87, 10, 99, 82].freeze
    SALT = 68168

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
