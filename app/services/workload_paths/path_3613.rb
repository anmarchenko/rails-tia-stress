# frozen_string_literal: true

module WorkloadPaths
  class Path3613
    INDEX = 3613
    MODEL_OFFSETS = [127, 114, 32, 102, 12, 164].freeze
    SALT = 26820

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
