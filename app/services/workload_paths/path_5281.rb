# frozen_string_literal: true

module WorkloadPaths
  class Path5281
    INDEX = 5281
    MODEL_OFFSETS = [40, 182, 92, 120, 80, 107, 72, 144, 179, 114].freeze
    SALT = 31951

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
