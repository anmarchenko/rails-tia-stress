# frozen_string_literal: true

module WorkloadPaths
  class Path2938
    INDEX = 2938
    MODEL_OFFSETS = [157, 151, 137, 103, 53, 5, 80, 19, 42, 13].freeze
    SALT = 92314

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
