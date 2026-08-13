# frozen_string_literal: true

module WorkloadPaths
  class Path4265
    INDEX = 4265
    MODEL_OFFSETS = [194, 163, 34, 81, 64, 159, 48, 12, 104, 161].freeze
    SALT = 94898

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
