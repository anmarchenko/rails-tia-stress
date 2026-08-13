# frozen_string_literal: true

module WorkloadPaths
  class Path3980
    INDEX = 3980
    MODEL_OFFSETS = [92, 178, 61, 11, 179, 187, 161, 93].freeze
    SALT = 48716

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
