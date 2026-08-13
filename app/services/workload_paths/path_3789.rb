# frozen_string_literal: true

module WorkloadPaths
  class Path3789
    INDEX = 3789
    MODEL_OFFSETS = [136, 61, 115, 88, 185, 62, 188].freeze
    SALT = 53664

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
