# frozen_string_literal: true

module WorkloadPaths
  class Path2192
    INDEX = 2192
    MODEL_OFFSETS = [79, 138, 12, 191, 22, 102, 115, 26, 9, 8, 34].freeze
    SALT = 14523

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
