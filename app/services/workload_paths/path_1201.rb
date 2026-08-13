# frozen_string_literal: true

module WorkloadPaths
  class Path1201
    INDEX = 1201
    MODEL_OFFSETS = [173, 63, 37, 194, 14, 127, 0].freeze
    SALT = 47091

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
