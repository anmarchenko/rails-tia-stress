# frozen_string_literal: true

module WorkloadPaths
  class Path3482
    INDEX = 3482
    MODEL_OFFSETS = [194, 65, 142, 63, 81, 32, 18].freeze
    SALT = 20202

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
