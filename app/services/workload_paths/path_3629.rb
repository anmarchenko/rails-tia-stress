# frozen_string_literal: true

module WorkloadPaths
  class Path3629
    INDEX = 3629
    MODEL_OFFSETS = [38, 109, 157, 196, 77, 28, 107, 124, 164].freeze
    SALT = 22504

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
