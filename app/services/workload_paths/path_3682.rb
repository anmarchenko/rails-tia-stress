# frozen_string_literal: true

module WorkloadPaths
  class Path3682
    INDEX = 3682
    MODEL_OFFSETS = [88, 123, 52, 143, 149, 122, 150, 44, 81, 120].freeze
    SALT = 98359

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
