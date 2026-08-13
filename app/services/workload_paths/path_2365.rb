# frozen_string_literal: true

module WorkloadPaths
  class Path2365
    INDEX = 2365
    MODEL_OFFSETS = [164, 72, 21].freeze
    SALT = 79895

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
