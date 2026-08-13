# frozen_string_literal: true

module WorkloadPaths
  class Path1048
    INDEX = 1048
    MODEL_OFFSETS = [169, 58, 184, 106, 47, 134, 46, 141, 23, 196, 16].freeze
    SALT = 22092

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
