# frozen_string_literal: true

module WorkloadPaths
  class Path4367
    INDEX = 4367
    MODEL_OFFSETS = [193, 52, 166, 55, 112, 64, 153, 42, 57].freeze
    SALT = 58315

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
