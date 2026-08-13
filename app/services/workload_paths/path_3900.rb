# frozen_string_literal: true

module WorkloadPaths
  class Path3900
    INDEX = 3900
    MODEL_OFFSETS = [99, 145, 197, 78, 67, 115, 16, 54].freeze
    SALT = 19245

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
