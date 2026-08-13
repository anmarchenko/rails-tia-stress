# frozen_string_literal: true

module WorkloadPaths
  class Path2220
    INDEX = 2220
    MODEL_OFFSETS = [70, 111, 84, 47, 185, 102, 19, 128, 30, 61, 77, 140].freeze
    SALT = 15995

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
