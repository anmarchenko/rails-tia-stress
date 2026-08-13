# frozen_string_literal: true

module WorkloadPaths
  class Path3848
    INDEX = 3848
    MODEL_OFFSETS = [171, 47, 109, 178, 79, 116, 37, 46].freeze
    SALT = 25359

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
