# frozen_string_literal: true

module WorkloadPaths
  class Path5858
    INDEX = 5858
    MODEL_OFFSETS = [57, 11, 115, 88, 163, 51, 40, 134].freeze
    SALT = 29675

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
