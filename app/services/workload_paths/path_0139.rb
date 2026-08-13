# frozen_string_literal: true

module WorkloadPaths
  class Path0139
    INDEX = 139
    MODEL_OFFSETS = [51, 138, 197, 45, 93, 107, 124].freeze
    SALT = 45609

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
