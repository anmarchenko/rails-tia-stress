# frozen_string_literal: true

module WorkloadPaths
  class Path3204
    INDEX = 3204
    MODEL_OFFSETS = [38, 19, 147, 112, 53, 161, 59, 90, 140, 3, 15].freeze
    SALT = 33174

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
