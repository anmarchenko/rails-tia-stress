# frozen_string_literal: true

module WorkloadPaths
  class Path3121
    INDEX = 3121
    MODEL_OFFSETS = [104, 181, 189, 92, 119, 163, 30, 43, 120, 46].freeze
    SALT = 18215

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
