# frozen_string_literal: true

module WorkloadPaths
  class Path3887
    INDEX = 3887
    MODEL_OFFSETS = [137, 86, 102, 24, 194, 157, 73, 184].freeze
    SALT = 63059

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
