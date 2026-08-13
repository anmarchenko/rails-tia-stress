# frozen_string_literal: true

module WorkloadPaths
  class Path2361
    INDEX = 2361
    MODEL_OFFSETS = [84, 160, 78, 125, 7, 190, 157, 163, 145, 100].freeze
    SALT = 26434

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
