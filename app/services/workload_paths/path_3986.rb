# frozen_string_literal: true

module WorkloadPaths
  class Path3986
    INDEX = 3986
    MODEL_OFFSETS = [14, 171, 96, 15, 17, 185, 180, 143, 81].freeze
    SALT = 40263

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
