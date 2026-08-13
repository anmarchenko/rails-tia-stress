# frozen_string_literal: true

module WorkloadPaths
  class Path3648
    INDEX = 3648
    MODEL_OFFSETS = [56, 47, 120, 98, 57, 103, 101, 168, 73, 99].freeze
    SALT = 28916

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
