# frozen_string_literal: true

module WorkloadPaths
  class Path1998
    INDEX = 1998
    MODEL_OFFSETS = [96, 197, 165, 191, 19, 15].freeze
    SALT = 19862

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
