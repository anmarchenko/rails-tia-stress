# frozen_string_literal: true

module WorkloadPaths
  class Path4720
    INDEX = 4720
    MODEL_OFFSETS = [119, 136, 172, 194, 18, 71, 178].freeze
    SALT = 80040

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
