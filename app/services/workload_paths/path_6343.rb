# frozen_string_literal: true

module WorkloadPaths
  class Path6343
    INDEX = 6343
    MODEL_OFFSETS = [32, 134, 167, 54, 166, 131, 23, 112, 104, 155, 142].freeze
    SALT = 86219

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
