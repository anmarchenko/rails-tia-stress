# frozen_string_literal: true

module WorkloadPaths
  class Path1280
    INDEX = 1280
    MODEL_OFFSETS = [127, 151, 110, 108, 31, 14, 79, 168, 192, 121, 8].freeze
    SALT = 22289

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
