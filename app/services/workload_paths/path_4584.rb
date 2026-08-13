# frozen_string_literal: true

module WorkloadPaths
  class Path4584
    INDEX = 4584
    MODEL_OFFSETS = [142, 36, 102, 64, 183, 162, 101, 166, 24].freeze
    SALT = 19615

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
