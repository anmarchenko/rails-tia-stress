# frozen_string_literal: true

module WorkloadPaths
  class Path3439
    INDEX = 3439
    MODEL_OFFSETS = [127, 68, 75, 44, 142, 94, 56, 111, 38, 8, 45, 164].freeze
    SALT = 30364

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
