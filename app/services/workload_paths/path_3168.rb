# frozen_string_literal: true

module WorkloadPaths
  class Path3168
    INDEX = 3168
    MODEL_OFFSETS = [55, 143, 89, 165, 122, 123, 167, 174, 43, 182].freeze
    SALT = 57430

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
