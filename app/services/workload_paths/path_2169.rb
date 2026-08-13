# frozen_string_literal: true

module WorkloadPaths
  class Path2169
    INDEX = 2169
    MODEL_OFFSETS = [122, 34, 182, 43, 157, 168, 49, 26, 5].freeze
    SALT = 63169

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
