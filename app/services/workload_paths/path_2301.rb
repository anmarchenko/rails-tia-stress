# frozen_string_literal: true

module WorkloadPaths
  class Path2301
    INDEX = 2301
    MODEL_OFFSETS = [128, 150, 15, 24, 112, 121, 100, 160, 23].freeze
    SALT = 37326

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
