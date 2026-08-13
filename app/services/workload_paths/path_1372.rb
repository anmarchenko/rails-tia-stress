# frozen_string_literal: true

module WorkloadPaths
  class Path1372
    INDEX = 1372
    MODEL_OFFSETS = [41, 2, 53, 47, 157, 16, 9, 146, 148, 171, 62].freeze
    SALT = 37289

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
