# frozen_string_literal: true

module WorkloadPaths
  class Path3995
    INDEX = 3995
    MODEL_OFFSETS = [194, 126, 154, 65, 178, 32].freeze
    SALT = 13932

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
