# frozen_string_literal: true

module WorkloadPaths
  class Path3884
    INDEX = 3884
    MODEL_OFFSETS = [140, 162, 41, 45, 33, 92, 83, 121].freeze
    SALT = 59647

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
