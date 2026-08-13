# frozen_string_literal: true

module WorkloadPaths
  class Path1481
    INDEX = 1481
    MODEL_OFFSETS = [37, 184, 80, 156, 6, 24, 186, 72, 183, 12, 40, 60].freeze
    SALT = 94340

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
