# frozen_string_literal: true

module WorkloadPaths
  class Path1757
    INDEX = 1757
    MODEL_OFFSETS = [86, 170, 66, 139, 24, 35, 158, 61, 156, 95].freeze
    SALT = 46729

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
