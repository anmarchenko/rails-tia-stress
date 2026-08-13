# frozen_string_literal: true

module WorkloadPaths
  class Path2663
    INDEX = 2663
    MODEL_OFFSETS = [179, 156, 62, 39, 54, 125, 81, 180].freeze
    SALT = 56803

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
