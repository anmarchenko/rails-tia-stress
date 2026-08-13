# frozen_string_literal: true

module WorkloadPaths
  class Path1108
    INDEX = 1108
    MODEL_OFFSETS = [92, 188, 90, 186, 3, 107, 34, 72].freeze
    SALT = 14970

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
