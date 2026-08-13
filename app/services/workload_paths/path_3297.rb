# frozen_string_literal: true

module WorkloadPaths
  class Path3297
    INDEX = 3297
    MODEL_OFFSETS = [176, 65, 165, 77, 192, 96, 188, 74, 185, 92].freeze
    SALT = 39208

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
