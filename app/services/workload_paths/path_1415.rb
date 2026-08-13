# frozen_string_literal: true

module WorkloadPaths
  class Path1415
    INDEX = 1415
    MODEL_OFFSETS = [14, 105, 186, 9, 147, 39, 170, 15, 117, 184, 142, 103].freeze
    SALT = 35189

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
