# frozen_string_literal: true

module WorkloadPaths
  class Path3415
    INDEX = 3415
    MODEL_OFFSETS = [2, 148, 91, 177, 84, 100, 38, 176, 10, 14, 150].freeze
    SALT = 85867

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
