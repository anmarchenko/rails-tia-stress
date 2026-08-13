# frozen_string_literal: true

module WorkloadPaths
  class Path2988
    INDEX = 2988
    MODEL_OFFSETS = [173, 147, 187, 80, 109, 36, 53, 160, 136].freeze
    SALT = 74164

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
