# frozen_string_literal: true

module WorkloadPaths
  class Path4429
    INDEX = 4429
    MODEL_OFFSETS = [28, 51, 180].freeze
    SALT = 71318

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
