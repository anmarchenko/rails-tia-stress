# frozen_string_literal: true

module WorkloadPaths
  class Path4846
    INDEX = 4846
    MODEL_OFFSETS = [19, 171, 84, 124, 152, 32, 114, 45, 42, 173].freeze
    SALT = 61295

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
