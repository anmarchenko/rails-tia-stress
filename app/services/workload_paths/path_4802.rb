# frozen_string_literal: true

module WorkloadPaths
  class Path4802
    INDEX = 4802
    MODEL_OFFSETS = [43, 50, 1, 133, 104, 162, 125, 99, 116, 95, 28].freeze
    SALT = 90778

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
