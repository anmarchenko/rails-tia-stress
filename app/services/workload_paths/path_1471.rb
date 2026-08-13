# frozen_string_literal: true

module WorkloadPaths
  class Path1471
    INDEX = 1471
    MODEL_OFFSETS = [192, 188, 115, 61, 70, 109].freeze
    SALT = 47365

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
