# frozen_string_literal: true

module WorkloadPaths
  class Path4473
    INDEX = 4473
    MODEL_OFFSETS = [159, 70, 80, 105, 72, 135, 63, 120].freeze
    SALT = 33108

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
