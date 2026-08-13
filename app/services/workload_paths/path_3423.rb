# frozen_string_literal: true

module WorkloadPaths
  class Path3423
    INDEX = 3423
    MODEL_OFFSETS = [22, 81, 182, 103, 35, 46].freeze
    SALT = 41337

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
