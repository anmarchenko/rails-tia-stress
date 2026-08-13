# frozen_string_literal: true

module WorkloadPaths
  class Path0232
    INDEX = 232
    MODEL_OFFSETS = [194, 186, 52, 176, 31, 64, 12, 14, 199].freeze
    SALT = 10135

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
