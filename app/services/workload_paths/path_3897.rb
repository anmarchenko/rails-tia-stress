# frozen_string_literal: true

module WorkloadPaths
  class Path3897
    INDEX = 3897
    MODEL_OFFSETS = [119, 84, 51, 72, 96, 100, 79, 91].freeze
    SALT = 69034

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
