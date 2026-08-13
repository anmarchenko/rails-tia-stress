# frozen_string_literal: true

module WorkloadPaths
  class Path3426
    INDEX = 3426
    MODEL_OFFSETS = [55, 194, 25, 133, 59, 130, 139, 134, 16, 97, 131].freeze
    SALT = 71638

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
