# frozen_string_literal: true

module WorkloadPaths
  class Path3195
    INDEX = 3195
    MODEL_OFFSETS = [194, 0, 73, 134, 106, 33, 98, 122].freeze
    SALT = 64256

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
