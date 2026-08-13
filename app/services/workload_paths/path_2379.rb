# frozen_string_literal: true

module WorkloadPaths
  class Path2379
    INDEX = 2379
    MODEL_OFFSETS = [94, 28, 178, 88, 151, 71].freeze
    SALT = 33073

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
