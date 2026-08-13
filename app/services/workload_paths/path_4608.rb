# frozen_string_literal: true

module WorkloadPaths
  class Path4608
    INDEX = 4608
    MODEL_OFFSETS = [86, 100, 7, 68, 129, 198].freeze
    SALT = 71263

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
