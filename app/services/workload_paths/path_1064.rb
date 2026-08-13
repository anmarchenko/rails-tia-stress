# frozen_string_literal: true

module WorkloadPaths
  class Path1064
    INDEX = 1064
    MODEL_OFFSETS = [92, 9, 154, 63, 141, 104, 182, 34, 108, 21].freeze
    SALT = 28241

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
