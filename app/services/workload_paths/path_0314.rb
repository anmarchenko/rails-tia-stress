# frozen_string_literal: true

module WorkloadPaths
  class Path0314
    INDEX = 314
    MODEL_OFFSETS = [81, 146, 7, 129, 98, 113].freeze
    SALT = 53347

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
