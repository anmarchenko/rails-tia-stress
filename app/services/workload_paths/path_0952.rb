# frozen_string_literal: true

module WorkloadPaths
  class Path0952
    INDEX = 952
    MODEL_OFFSETS = [163, 28, 125, 27, 111, 151].freeze
    SALT = 54734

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
