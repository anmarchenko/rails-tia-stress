# frozen_string_literal: true

module WorkloadPaths
  class Path1702
    INDEX = 1702
    MODEL_OFFSETS = [80, 28, 11, 119, 90, 101, 193, 147, 133, 130, 195].freeze
    SALT = 97231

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
