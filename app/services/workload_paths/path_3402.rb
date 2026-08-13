# frozen_string_literal: true

module WorkloadPaths
  class Path3402
    INDEX = 3402
    MODEL_OFFSETS = [70, 136, 192, 92, 1, 44, 7, 67].freeze
    SALT = 30992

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
