# frozen_string_literal: true

module WorkloadPaths
  class Path2603
    INDEX = 2603
    MODEL_OFFSETS = [112, 127, 117, 2, 1, 60, 49, 114, 94, 73, 157, 190].freeze
    SALT = 65004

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
