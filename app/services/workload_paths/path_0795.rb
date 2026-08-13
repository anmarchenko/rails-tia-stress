# frozen_string_literal: true

module WorkloadPaths
  class Path0795
    INDEX = 795
    MODEL_OFFSETS = [4, 139, 116, 61, 192, 39, 194, 24, 46, 31].freeze
    SALT = 71490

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
