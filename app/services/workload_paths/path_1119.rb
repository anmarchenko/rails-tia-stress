# frozen_string_literal: true

module WorkloadPaths
  class Path1119
    INDEX = 1119
    MODEL_OFFSETS = [180, 160, 88, 19, 35, 114, 118, 84, 101, 12, 77].freeze
    SALT = 60699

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
