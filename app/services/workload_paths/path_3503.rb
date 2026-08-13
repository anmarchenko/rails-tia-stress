# frozen_string_literal: true

module WorkloadPaths
  class Path3503
    INDEX = 3503
    MODEL_OFFSETS = [150, 169, 44, 167, 102, 0, 151, 116].freeze
    SALT = 96644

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
