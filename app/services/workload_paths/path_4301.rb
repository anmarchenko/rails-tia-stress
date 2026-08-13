# frozen_string_literal: true

module WorkloadPaths
  class Path4301
    INDEX = 4301
    MODEL_OFFSETS = [191, 143, 8, 102, 100, 3].freeze
    SALT = 63265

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
