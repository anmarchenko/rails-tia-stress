# frozen_string_literal: true

module WorkloadPaths
  class Path1398
    INDEX = 1398
    MODEL_OFFSETS = [141, 148, 88, 197, 52, 37, 8, 7, 170, 48, 16, 33].freeze
    SALT = 52234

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
