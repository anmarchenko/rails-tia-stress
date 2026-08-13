# frozen_string_literal: true

module WorkloadPaths
  class Path6990
    INDEX = 6990
    MODEL_OFFSETS = [129, 52, 61, 128, 124, 138, 116, 42, 189, 130].freeze
    SALT = 10046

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
