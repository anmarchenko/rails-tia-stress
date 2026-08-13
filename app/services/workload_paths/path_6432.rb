# frozen_string_literal: true

module WorkloadPaths
  class Path6432
    INDEX = 6432
    MODEL_OFFSETS = [9, 161, 78, 84, 47, 31, 16, 86].freeze
    SALT = 59101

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
