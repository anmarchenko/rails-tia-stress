# frozen_string_literal: true

module WorkloadPaths
  class Path1621
    INDEX = 1621
    MODEL_OFFSETS = [23, 139, 21, 15, 145, 20, 116, 14, 71, 198, 31, 0].freeze
    SALT = 42592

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
