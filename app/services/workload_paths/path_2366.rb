# frozen_string_literal: true

module WorkloadPaths
  class Path2366
    INDEX = 2366
    MODEL_OFFSETS = [25, 159, 55, 23, 54, 105, 118, 131, 57, 165, 88].freeze
    SALT = 31803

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
