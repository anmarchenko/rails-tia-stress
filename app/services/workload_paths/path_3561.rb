# frozen_string_literal: true

module WorkloadPaths
  class Path3561
    INDEX = 3561
    MODEL_OFFSETS = [52, 139, 34, 160, 133].freeze
    SALT = 59032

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
