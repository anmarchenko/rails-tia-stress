# frozen_string_literal: true

module WorkloadPaths
  class Path0395
    INDEX = 395
    MODEL_OFFSETS = [56, 45, 191, 194, 60, 23, 91, 38, 126].freeze
    SALT = 33011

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
