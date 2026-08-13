# frozen_string_literal: true

module WorkloadPaths
  class Path3215
    INDEX = 3215
    MODEL_OFFSETS = [41, 135, 145, 26, 83, 30, 14].freeze
    SALT = 30998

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
