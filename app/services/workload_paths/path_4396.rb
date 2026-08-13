# frozen_string_literal: true

module WorkloadPaths
  class Path4396
    INDEX = 4396
    MODEL_OFFSETS = [49, 7, 104, 145, 195, 197, 26].freeze
    SALT = 67593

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
