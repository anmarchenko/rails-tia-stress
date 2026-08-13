# frozen_string_literal: true

module WorkloadPaths
  class Path3545
    INDEX = 3545
    MODEL_OFFSETS = [58, 121, 126, 48, 117, 134, 143, 115, 171, 103, 144].freeze
    SALT = 99568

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
