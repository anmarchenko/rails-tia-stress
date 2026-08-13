# frozen_string_literal: true

module WorkloadPaths
  class Path4948
    INDEX = 4948
    MODEL_OFFSETS = [89, 176, 54, 100, 147, 150, 30].freeze
    SALT = 85704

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
