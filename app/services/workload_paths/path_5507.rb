# frozen_string_literal: true

module WorkloadPaths
  class Path5507
    INDEX = 5507
    MODEL_OFFSETS = [59, 124, 125, 12, 156, 110, 106, 165, 33].freeze
    SALT = 46372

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
