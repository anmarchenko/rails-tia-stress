# frozen_string_literal: true

module WorkloadPaths
  class Path1808
    INDEX = 1808
    MODEL_OFFSETS = [147, 8, 159, 7, 14, 109, 178, 43, 165, 77, 98, 46].freeze
    SALT = 15836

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
