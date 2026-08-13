# frozen_string_literal: true

module WorkloadPaths
  class Path1652
    INDEX = 1652
    MODEL_OFFSETS = [166, 27, 197, 51, 85, 184, 136, 144, 190, 81, 4].freeze
    SALT = 58532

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
