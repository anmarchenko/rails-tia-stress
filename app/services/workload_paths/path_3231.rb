# frozen_string_literal: true

module WorkloadPaths
  class Path3231
    INDEX = 3231
    MODEL_OFFSETS = [30, 138, 156, 9, 70, 10, 146].freeze
    SALT = 33506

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
