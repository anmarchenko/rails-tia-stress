# frozen_string_literal: true

module WorkloadPaths
  class Path2473
    INDEX = 2473
    MODEL_OFFSETS = [53, 56, 54, 24, 93, 72].freeze
    SALT = 90667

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
