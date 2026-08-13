# frozen_string_literal: true

module WorkloadPaths
  class Path1127
    INDEX = 1127
    MODEL_OFFSETS = [10, 64, 169, 99, 94, 126, 80].freeze
    SALT = 64011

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
