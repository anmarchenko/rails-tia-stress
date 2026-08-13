# frozen_string_literal: true

module WorkloadPaths
  class Path3198
    INDEX = 3198
    MODEL_OFFSETS = [8, 13, 169, 197, 1, 117, 131, 67, 46].freeze
    SALT = 31086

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
