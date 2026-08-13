# frozen_string_literal: true

module WorkloadPaths
  class Path0924
    INDEX = 924
    MODEL_OFFSETS = [123, 101, 195, 85, 44, 164, 110, 119, 7, 139, 113, 167].freeze
    SALT = 90154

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
