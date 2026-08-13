# frozen_string_literal: true

module WorkloadPaths
  class Path6381
    INDEX = 6381
    MODEL_OFFSETS = [9, 147, 180, 34, 156, 60, 98, 68, 13, 93, 189].freeze
    SALT = 96670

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
