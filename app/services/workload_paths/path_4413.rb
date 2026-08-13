# frozen_string_literal: true

module WorkloadPaths
  class Path4413
    INDEX = 4413
    MODEL_OFFSETS = [118, 162, 137, 9, 12].freeze
    SALT = 54664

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
