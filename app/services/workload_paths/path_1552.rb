# frozen_string_literal: true

module WorkloadPaths
  class Path1552
    INDEX = 1552
    MODEL_OFFSETS = [163, 142, 117, 151, 164, 141, 39, 17].freeze
    SALT = 57890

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
