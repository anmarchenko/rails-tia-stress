# frozen_string_literal: true

module WorkloadPaths
  class Path2324
    INDEX = 2324
    MODEL_OFFSETS = [144, 158, 101, 160, 103, 123, 121, 3, 5].freeze
    SALT = 93732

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
