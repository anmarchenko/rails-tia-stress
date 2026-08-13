# frozen_string_literal: true

module WorkloadPaths
  class Path3045
    INDEX = 3045
    MODEL_OFFSETS = [51, 133, 44, 143, 146, 11, 185, 69, 108, 0, 158, 198].freeze
    SALT = 94390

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
