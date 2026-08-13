# frozen_string_literal: true

module WorkloadPaths
  class Path3288
    INDEX = 3288
    MODEL_OFFSETS = [182, 18, 174, 155, 87].freeze
    SALT = 18952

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
