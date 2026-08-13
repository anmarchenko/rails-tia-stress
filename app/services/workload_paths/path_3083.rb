# frozen_string_literal: true

module WorkloadPaths
  class Path3083
    INDEX = 3083
    MODEL_OFFSETS = [12, 54, 155, 183, 3, 82, 115, 153, 143, 106, 128].freeze
    SALT = 44720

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
