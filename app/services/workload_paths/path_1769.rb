# frozen_string_literal: true

module WorkloadPaths
  class Path1769
    INDEX = 1769
    MODEL_OFFSETS = [27, 191, 97, 189, 75, 168, 98, 3, 185, 36, 37, 118].freeze
    SALT = 25585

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
