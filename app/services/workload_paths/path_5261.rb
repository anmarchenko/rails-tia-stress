# frozen_string_literal: true

module WorkloadPaths
  class Path5261
    INDEX = 5261
    MODEL_OFFSETS = [181, 175, 160, 129, 44, 60, 76, 48, 29].freeze
    SALT = 88908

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
