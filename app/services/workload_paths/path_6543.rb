# frozen_string_literal: true

module WorkloadPaths
  class Path6543
    INDEX = 6543
    MODEL_OFFSETS = [43, 23, 22, 54, 162, 142, 166].freeze
    SALT = 89641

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
