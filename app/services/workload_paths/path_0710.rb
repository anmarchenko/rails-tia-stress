# frozen_string_literal: true

module WorkloadPaths
  class Path0710
    INDEX = 710
    MODEL_OFFSETS = [47, 109, 61, 35, 15, 103, 39, 30, 58, 72, 92].freeze
    SALT = 77408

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
