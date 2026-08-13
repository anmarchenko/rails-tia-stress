# frozen_string_literal: true

module WorkloadPaths
  class Path3952
    INDEX = 3952
    MODEL_OFFSETS = [157, 151, 5, 33, 62, 182, 138].freeze
    SALT = 93225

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
