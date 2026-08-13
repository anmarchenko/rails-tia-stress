# frozen_string_literal: true

module WorkloadPaths
  class Path4215
    INDEX = 4215
    MODEL_OFFSETS = [28, 194, 14, 155, 154, 128, 16].freeze
    SALT = 98993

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
