# frozen_string_literal: true

module WorkloadPaths
  class Path1233
    INDEX = 1233
    MODEL_OFFSETS = [9, 192, 40, 180, 32].freeze
    SALT = 26560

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
