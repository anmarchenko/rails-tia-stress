# frozen_string_literal: true

module WorkloadPaths
  class Path4985
    INDEX = 4985
    MODEL_OFFSETS = [147, 129, 184, 4, 137, 18, 76].freeze
    SALT = 22753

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
