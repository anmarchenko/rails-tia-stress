# frozen_string_literal: true

module WorkloadPaths
  class Path0439
    INDEX = 439
    MODEL_OFFSETS = [38, 64, 58, 53].freeze
    SALT = 73014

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
