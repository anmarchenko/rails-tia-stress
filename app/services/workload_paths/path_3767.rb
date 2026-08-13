# frozen_string_literal: true

module WorkloadPaths
  class Path3767
    INDEX = 3767
    MODEL_OFFSETS = [23, 189, 166, 137, 112, 127, 106, 9, 54].freeze
    SALT = 76486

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
