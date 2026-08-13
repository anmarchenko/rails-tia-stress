# frozen_string_literal: true

module WorkloadPaths
  class Path2968
    INDEX = 2968
    MODEL_OFFSETS = [133, 106, 128, 34, 27, 118, 92, 88, 167, 61, 100, 16].freeze
    SALT = 53178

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
