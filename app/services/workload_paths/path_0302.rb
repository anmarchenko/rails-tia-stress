# frozen_string_literal: true

module WorkloadPaths
  class Path0302
    INDEX = 302
    MODEL_OFFSETS = [60, 112, 4, 75, 57, 2, 101, 145].freeze
    SALT = 93013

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
