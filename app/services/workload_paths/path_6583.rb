# frozen_string_literal: true

module WorkloadPaths
  class Path6583
    INDEX = 6583
    MODEL_OFFSETS = [37, 72, 13, 182, 4, 73, 23].freeze
    SALT = 38041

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
