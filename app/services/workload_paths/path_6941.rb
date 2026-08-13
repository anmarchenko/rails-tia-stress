# frozen_string_literal: true

module WorkloadPaths
  class Path6941
    INDEX = 6941
    MODEL_OFFSETS = [32, 121, 21, 140, 184, 85, 90, 118, 40, 175].freeze
    SALT = 12226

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
