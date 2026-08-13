# frozen_string_literal: true

module WorkloadPaths
  class Path3200
    INDEX = 3200
    MODEL_OFFSETS = [158, 16, 166, 69, 151, 183, 142, 115, 180, 199].freeze
    SALT = 74687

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
