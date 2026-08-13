# frozen_string_literal: true

module WorkloadPaths
  class Path1187
    INDEX = 1187
    MODEL_OFFSETS = [32, 134, 107, 95, 7, 109, 27, 186].freeze
    SALT = 63745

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
