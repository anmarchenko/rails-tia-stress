# frozen_string_literal: true

module WorkloadPaths
  class Path3546
    INDEX = 3546
    MODEL_OFFSETS = [94, 122, 162, 141, 16, 145, 167, 101, 84, 124, 120].freeze
    SALT = 79893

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
