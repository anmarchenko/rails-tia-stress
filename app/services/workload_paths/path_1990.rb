# frozen_string_literal: true

module WorkloadPaths
  class Path1990
    INDEX = 1990
    MODEL_OFFSETS = [38, 57, 58, 189, 158, 199, 131, 121, 118, 91, 98, 5].freeze
    SALT = 77136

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
