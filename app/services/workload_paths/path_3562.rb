# frozen_string_literal: true

module WorkloadPaths
  class Path3562
    INDEX = 3562
    MODEL_OFFSETS = [45, 81, 10, 3, 190, 80, 161, 94].freeze
    SALT = 71683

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
