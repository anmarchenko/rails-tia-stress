# frozen_string_literal: true

module WorkloadPaths
  class Path3477
    INDEX = 3477
    MODEL_OFFSETS = [4, 142, 76, 96, 163, 184, 71, 93, 150, 2, 131, 19].freeze
    SALT = 31341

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
