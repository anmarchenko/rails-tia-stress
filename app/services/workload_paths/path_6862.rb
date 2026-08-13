# frozen_string_literal: true

module WorkloadPaths
  class Path6862
    INDEX = 6862
    MODEL_OFFSETS = [187, 38, 61, 193, 12].freeze
    SALT = 69289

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
