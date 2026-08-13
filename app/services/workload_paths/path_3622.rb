# frozen_string_literal: true

module WorkloadPaths
  class Path3622
    INDEX = 3622
    MODEL_OFFSETS = [140, 21, 11, 130, 189, 176, 2, 172, 15, 58, 77].freeze
    SALT = 52862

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
