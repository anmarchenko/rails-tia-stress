# frozen_string_literal: true

module WorkloadPaths
  class Path2229
    INDEX = 2229
    MODEL_OFFSETS = [122, 49, 168, 162, 94, 10, 28, 119, 85, 155, 110].freeze
    SALT = 17696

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
