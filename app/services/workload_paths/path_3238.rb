# frozen_string_literal: true

module WorkloadPaths
  class Path3238
    INDEX = 3238
    MODEL_OFFSETS = [89, 90, 119, 50, 146, 37, 53].freeze
    SALT = 71250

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
