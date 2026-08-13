# frozen_string_literal: true

module WorkloadPaths
  class Path6339
    INDEX = 6339
    MODEL_OFFSETS = [104, 138, 51, 98, 78, 171, 180, 131, 114, 123, 157].freeze
    SALT = 87580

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
