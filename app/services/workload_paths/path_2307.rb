# frozen_string_literal: true

module WorkloadPaths
  class Path2307
    INDEX = 2307
    MODEL_OFFSETS = [153, 7, 129, 5, 183, 80, 23, 39, 106, 61, 89].freeze
    SALT = 96914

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
