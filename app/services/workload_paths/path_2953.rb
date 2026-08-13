# frozen_string_literal: true

module WorkloadPaths
  class Path2953
    INDEX = 2953
    MODEL_OFFSETS = [20, 46, 151, 131, 55, 115, 137, 197, 109, 152].freeze
    SALT = 92548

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
