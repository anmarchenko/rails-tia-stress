# frozen_string_literal: true

module WorkloadPaths
  class Path3013
    INDEX = 3013
    MODEL_OFFSETS = [12, 183, 189, 66, 13, 46, 35, 87, 26, 17, 30].freeze
    SALT = 56135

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
