# frozen_string_literal: true

module WorkloadPaths
  class Path0503
    INDEX = 503
    MODEL_OFFSETS = [87, 102, 51, 16, 132, 93, 167].freeze
    SALT = 51497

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
