# frozen_string_literal: true

module WorkloadPaths
  class Path3039
    INDEX = 3039
    MODEL_OFFSETS = [38, 118, 121, 44, 136, 142, 159, 107, 0].freeze
    SALT = 18713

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
