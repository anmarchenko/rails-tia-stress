# frozen_string_literal: true

module WorkloadPaths
  class Path1009
    INDEX = 1009
    MODEL_OFFSETS = [163, 123, 107, 2, 8, 57, 53, 7, 196, 105, 156, 50].freeze
    SALT = 57985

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
