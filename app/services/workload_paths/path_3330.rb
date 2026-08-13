# frozen_string_literal: true

module WorkloadPaths
  class Path3330
    INDEX = 3330
    MODEL_OFFSETS = [195, 160, 118, 41, 30, 129, 42, 94].freeze
    SALT = 63275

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
