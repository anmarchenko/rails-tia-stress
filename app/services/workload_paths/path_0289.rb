# frozen_string_literal: true

module WorkloadPaths
  class Path0289
    INDEX = 289
    MODEL_OFFSETS = [153, 137, 154, 59, 90, 81, 88, 157, 7, 111, 80].freeze
    SALT = 75523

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
