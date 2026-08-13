# frozen_string_literal: true

module WorkloadPaths
  class Path0178
    INDEX = 178
    MODEL_OFFSETS = [64, 52, 132, 188, 18, 101, 114, 40, 15, 82, 177, 113].freeze
    SALT = 51198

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
