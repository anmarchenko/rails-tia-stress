# frozen_string_literal: true

module WorkloadPaths
  class Path2351
    INDEX = 2351
    MODEL_OFFSETS = [72, 173, 179, 28, 194, 193, 150, 101, 184].freeze
    SALT = 35329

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
