# frozen_string_literal: true

module WorkloadPaths
  class Path2864
    INDEX = 2864
    MODEL_OFFSETS = [169, 51, 67, 178, 171, 118, 32, 131, 121, 166, 63, 175].freeze
    SALT = 58541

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
