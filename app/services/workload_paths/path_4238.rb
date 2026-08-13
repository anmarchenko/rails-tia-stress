# frozen_string_literal: true

module WorkloadPaths
  class Path4238
    INDEX = 4238
    MODEL_OFFSETS = [188, 23, 37, 104, 52, 171, 10, 184, 28, 73, 162, 4].freeze
    SALT = 63366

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
