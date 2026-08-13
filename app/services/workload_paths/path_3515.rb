# frozen_string_literal: true

module WorkloadPaths
  class Path3515
    INDEX = 3515
    MODEL_OFFSETS = [114, 62, 94, 133, 59, 115, 124, 27, 122, 36, 16, 46].freeze
    SALT = 14489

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
