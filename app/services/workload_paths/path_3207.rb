# frozen_string_literal: true

module WorkloadPaths
  class Path3207
    INDEX = 3207
    MODEL_OFFSETS = [2, 6, 73, 101, 8, 35, 7].freeze
    SALT = 48247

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
