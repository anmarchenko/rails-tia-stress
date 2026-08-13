# frozen_string_literal: true

module WorkloadPaths
  class Path2832
    INDEX = 2832
    MODEL_OFFSETS = [145, 92, 119, 99, 37, 176, 31, 118, 150].freeze
    SALT = 52468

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
