# frozen_string_literal: true

module WorkloadPaths
  class Path2895
    INDEX = 2895
    MODEL_OFFSETS = [8, 138, 37, 135, 122, 192, 63, 94, 60].freeze
    SALT = 53330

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
