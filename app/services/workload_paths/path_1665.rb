# frozen_string_literal: true

module WorkloadPaths
  class Path1665
    INDEX = 1665
    MODEL_OFFSETS = [160, 111, 38, 11, 64, 98, 117, 166, 71, 53, 88, 164].freeze
    SALT = 58144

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
