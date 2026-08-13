# frozen_string_literal: true

module WorkloadPaths
  class Path2279
    INDEX = 2279
    MODEL_OFFSETS = [69, 103, 104, 188, 40, 114, 85, 78, 124, 136, 156].freeze
    SALT = 67998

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
