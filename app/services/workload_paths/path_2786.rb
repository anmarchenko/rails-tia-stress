# frozen_string_literal: true

module WorkloadPaths
  class Path2786
    INDEX = 2786
    MODEL_OFFSETS = [91, 90, 6, 73, 54, 167, 95, 101, 185, 112, 125].freeze
    SALT = 76703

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
