# frozen_string_literal: true

module WorkloadPaths
  class Path5415
    INDEX = 5415
    MODEL_OFFSETS = [54, 75, 14, 198, 165, 119, 49, 42, 176, 168, 76].freeze
    SALT = 81595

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
