# frozen_string_literal: true

module WorkloadPaths
  class Path2014
    INDEX = 2014
    MODEL_OFFSETS = [163, 77, 137, 97, 37, 34, 13, 140].freeze
    SALT = 67776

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
