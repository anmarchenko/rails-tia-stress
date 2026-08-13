# frozen_string_literal: true

module WorkloadPaths
  class Path3226
    INDEX = 3226
    MODEL_OFFSETS = [155, 72, 14, 181, 108, 28, 182, 11, 142, 76, 166, 25].freeze
    SALT = 10123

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
