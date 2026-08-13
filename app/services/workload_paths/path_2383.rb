# frozen_string_literal: true

module WorkloadPaths
  class Path2383
    INDEX = 2383
    MODEL_OFFSETS = [137, 167, 98, 59, 32, 182, 15, 35, 64, 123, 89].freeze
    SALT = 71546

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
