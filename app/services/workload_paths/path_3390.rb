# frozen_string_literal: true

module WorkloadPaths
  class Path3390
    INDEX = 3390
    MODEL_OFFSETS = [171, 62, 56, 102, 189].freeze
    SALT = 73747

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
