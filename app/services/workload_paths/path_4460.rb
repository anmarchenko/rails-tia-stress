# frozen_string_literal: true

module WorkloadPaths
  class Path4460
    INDEX = 4460
    MODEL_OFFSETS = [100, 36, 123, 24, 167, 94, 59, 30].freeze
    SALT = 21172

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
