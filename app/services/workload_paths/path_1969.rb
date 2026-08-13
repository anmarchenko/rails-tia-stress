# frozen_string_literal: true

module WorkloadPaths
  class Path1969
    INDEX = 1969
    MODEL_OFFSETS = [105, 88, 10, 28, 68, 62, 168, 123].freeze
    SALT = 82226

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
