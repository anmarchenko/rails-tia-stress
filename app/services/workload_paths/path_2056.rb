# frozen_string_literal: true

module WorkloadPaths
  class Path2056
    INDEX = 2056
    MODEL_OFFSETS = [144, 15, 55, 51, 198, 70, 2, 178, 44, 182, 127].freeze
    SALT = 52575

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
