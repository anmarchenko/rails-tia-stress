# frozen_string_literal: true

module WorkloadPaths
  class Path0508
    INDEX = 508
    MODEL_OFFSETS = [6, 145, 77, 163, 136, 58, 42, 107, 152, 54].freeze
    SALT = 56931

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
