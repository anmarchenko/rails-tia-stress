# frozen_string_literal: true

module WorkloadPaths
  class Path3189
    INDEX = 3189
    MODEL_OFFSETS = [77, 123, 188, 80, 192, 156, 69, 173].freeze
    SALT = 53071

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
