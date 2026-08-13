# frozen_string_literal: true

module WorkloadPaths
  class Path2362
    INDEX = 2362
    MODEL_OFFSETS = [82, 9, 90, 161, 34].freeze
    SALT = 98343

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
