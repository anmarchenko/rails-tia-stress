# frozen_string_literal: true

module WorkloadPaths
  class Path1530
    INDEX = 1530
    MODEL_OFFSETS = [60, 99, 129, 46, 186, 162, 164, 31, 180, 120].freeze
    SALT = 26608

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
