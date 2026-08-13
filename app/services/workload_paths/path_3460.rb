# frozen_string_literal: true

module WorkloadPaths
  class Path3460
    INDEX = 3460
    MODEL_OFFSETS = [115, 59, 6, 119, 99, 111, 60].freeze
    SALT = 32655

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
