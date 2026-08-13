# frozen_string_literal: true

module WorkloadPaths
  class Path0739
    INDEX = 739
    MODEL_OFFSETS = [182, 93, 90, 136, 8, 5, 53, 138, 137, 159, 175, 78].freeze
    SALT = 91068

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
