# frozen_string_literal: true

module WorkloadPaths
  class Path2133
    INDEX = 2133
    MODEL_OFFSETS = [103, 159, 187, 32, 6, 153, 109, 184, 132, 29].freeze
    SALT = 54299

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
