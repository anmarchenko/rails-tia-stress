# frozen_string_literal: true

module WorkloadPaths
  class Path1755
    INDEX = 1755
    MODEL_OFFSETS = [157, 164, 99, 97, 50, 30, 138, 154, 1, 121].freeze
    SALT = 31732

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
