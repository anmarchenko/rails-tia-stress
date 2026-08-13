# frozen_string_literal: true

module WorkloadPaths
  class Path2259
    INDEX = 2259
    MODEL_OFFSETS = [8, 58, 126, 199, 61, 122, 185].freeze
    SALT = 96948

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
