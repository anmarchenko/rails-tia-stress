# frozen_string_literal: true

module WorkloadPaths
  class Path4661
    INDEX = 4661
    MODEL_OFFSETS = [145, 72, 187, 60, 2, 78, 55, 168, 77, 89].freeze
    SALT = 93704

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
