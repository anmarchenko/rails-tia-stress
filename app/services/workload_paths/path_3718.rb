# frozen_string_literal: true

module WorkloadPaths
  class Path3718
    INDEX = 3718
    MODEL_OFFSETS = [52, 57, 117, 163, 111, 32, 80, 124].freeze
    SALT = 30880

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
