# frozen_string_literal: true

module WorkloadPaths
  class Path3222
    INDEX = 3222
    MODEL_OFFSETS = [21, 111, 24, 33].freeze
    SALT = 36147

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
