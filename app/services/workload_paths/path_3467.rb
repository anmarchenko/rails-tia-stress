# frozen_string_literal: true

module WorkloadPaths
  class Path3467
    INDEX = 3467
    MODEL_OFFSETS = [19, 101, 63, 66].freeze
    SALT = 64129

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
