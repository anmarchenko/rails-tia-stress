# frozen_string_literal: true

module WorkloadPaths
  class Path4963
    INDEX = 4963
    MODEL_OFFSETS = [70, 139, 36, 89, 195, 16, 88, 41, 46, 162, 42, 75].freeze
    SALT = 70820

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
