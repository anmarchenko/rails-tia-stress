# frozen_string_literal: true

module WorkloadPaths
  class Path6353
    INDEX = 6353
    MODEL_OFFSETS = [103, 61, 85, 177, 152, 71, 133, 63].freeze
    SALT = 51345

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
