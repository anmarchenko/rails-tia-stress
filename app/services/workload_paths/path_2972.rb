# frozen_string_literal: true

module WorkloadPaths
  class Path2972
    INDEX = 2972
    MODEL_OFFSETS = [9, 97, 171, 121, 138, 35, 61, 15].freeze
    SALT = 17731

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
