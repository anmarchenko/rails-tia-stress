# frozen_string_literal: true

module WorkloadPaths
  class Path2338
    INDEX = 2338
    MODEL_OFFSETS = [22, 141, 77, 173, 81, 12, 92, 89, 46, 137, 123, 192].freeze
    SALT = 86261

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
