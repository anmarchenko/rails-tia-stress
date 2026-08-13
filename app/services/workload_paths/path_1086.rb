# frozen_string_literal: true

module WorkloadPaths
  class Path1086
    INDEX = 1086
    MODEL_OFFSETS = [14, 125, 85, 55, 43, 19, 49, 79, 94, 166, 171].freeze
    SALT = 44472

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
