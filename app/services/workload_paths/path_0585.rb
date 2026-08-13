# frozen_string_literal: true

module WorkloadPaths
  class Path0585
    INDEX = 585
    MODEL_OFFSETS = [44, 3, 73, 126, 111, 125, 38, 184, 62].freeze
    SALT = 84991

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
