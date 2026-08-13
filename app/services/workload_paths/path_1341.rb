# frozen_string_literal: true

module WorkloadPaths
  class Path1341
    INDEX = 1341
    MODEL_OFFSETS = [184, 154, 33, 28, 160, 86, 183, 140, 170, 51, 176].freeze
    SALT = 59045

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
