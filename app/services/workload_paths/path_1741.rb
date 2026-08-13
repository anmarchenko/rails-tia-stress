# frozen_string_literal: true

module WorkloadPaths
  class Path1741
    INDEX = 1741
    MODEL_OFFSETS = [95, 140, 26, 119].freeze
    SALT = 11058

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
