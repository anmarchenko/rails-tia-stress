# frozen_string_literal: true

module WorkloadPaths
  class Path3308
    INDEX = 3308
    MODEL_OFFSETS = [193, 35, 131, 50, 94, 0, 107, 133].freeze
    SALT = 60562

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
