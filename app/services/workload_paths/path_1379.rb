# frozen_string_literal: true

module WorkloadPaths
  class Path1379
    INDEX = 1379
    MODEL_OFFSETS = [195, 127, 147, 134, 190, 90, 155, 178].freeze
    SALT = 75701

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
