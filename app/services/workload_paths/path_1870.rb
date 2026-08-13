# frozen_string_literal: true

module WorkloadPaths
  class Path1870
    INDEX = 1870
    MODEL_OFFSETS = [46, 69, 121, 100, 66, 160, 98, 108, 38, 184, 75, 39].freeze
    SALT = 15965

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
