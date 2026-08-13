# frozen_string_literal: true

module WorkloadPaths
  class Path1443
    INDEX = 1443
    MODEL_OFFSETS = [172, 55, 75, 49, 42, 8, 126, 144].freeze
    SALT = 17936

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
