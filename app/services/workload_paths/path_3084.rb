# frozen_string_literal: true

module WorkloadPaths
  class Path3084
    INDEX = 3084
    MODEL_OFFSETS = [49, 159, 109, 98, 83, 44, 65, 66, 185, 135].freeze
    SALT = 54559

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
