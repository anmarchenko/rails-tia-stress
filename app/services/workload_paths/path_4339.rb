# frozen_string_literal: true

module WorkloadPaths
  class Path4339
    INDEX = 4339
    MODEL_OFFSETS = [82, 74, 189, 110, 137, 12, 138, 125, 45, 155].freeze
    SALT = 48412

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
