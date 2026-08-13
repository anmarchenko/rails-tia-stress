# frozen_string_literal: true

module WorkloadPaths
  class Path5735
    INDEX = 5735
    MODEL_OFFSETS = [53, 153, 116, 66, 135, 104, 124, 12, 134, 122, 2, 100].freeze
    SALT = 64391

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
