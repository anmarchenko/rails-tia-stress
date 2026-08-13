# frozen_string_literal: true

module WorkloadPaths
  class Path1545
    INDEX = 1545
    MODEL_OFFSETS = [17, 41, 191, 68, 7, 130, 144, 48, 70, 124, 50].freeze
    SALT = 89511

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
