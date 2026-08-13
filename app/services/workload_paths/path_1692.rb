# frozen_string_literal: true

module WorkloadPaths
  class Path1692
    INDEX = 1692
    MODEL_OFFSETS = [91, 2, 64, 134, 125, 181, 52, 72, 118].freeze
    SALT = 97540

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
