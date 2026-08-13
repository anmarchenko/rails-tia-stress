# frozen_string_literal: true

module WorkloadPaths
  class Path2904
    INDEX = 2904
    MODEL_OFFSETS = [180, 45, 108, 131, 184, 57, 118, 19, 174, 103, 147].freeze
    SALT = 61920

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
