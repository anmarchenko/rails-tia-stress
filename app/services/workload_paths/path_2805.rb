# frozen_string_literal: true

module WorkloadPaths
  class Path2805
    INDEX = 2805
    MODEL_OFFSETS = [20, 0, 53, 118, 4, 123, 50].freeze
    SALT = 12893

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
