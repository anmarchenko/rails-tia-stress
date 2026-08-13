# frozen_string_literal: true

module WorkloadPaths
  class Path1853
    INDEX = 1853
    MODEL_OFFSETS = [13, 115, 126, 58, 70, 56, 111, 52, 51, 161, 104, 72].freeze
    SALT = 73654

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
