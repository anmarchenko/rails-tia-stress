# frozen_string_literal: true

module WorkloadPaths
  class Path1739
    INDEX = 1739
    MODEL_OFFSETS = [24, 47, 22, 4, 5, 136, 88, 138, 108, 169, 148].freeze
    SALT = 30800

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
