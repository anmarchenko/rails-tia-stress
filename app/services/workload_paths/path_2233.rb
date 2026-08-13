# frozen_string_literal: true

module WorkloadPaths
  class Path2233
    INDEX = 2233
    MODEL_OFFSETS = [10, 161, 179, 60, 32, 54, 126, 118, 166, 56, 190].freeze
    SALT = 82052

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
