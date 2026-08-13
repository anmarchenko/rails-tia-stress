# frozen_string_literal: true

module WorkloadPaths
  class Path1003
    INDEX = 1003
    MODEL_OFFSETS = [141, 2, 127, 93, 188, 52, 41, 176].freeze
    SALT = 50209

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
