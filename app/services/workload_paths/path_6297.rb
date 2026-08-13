# frozen_string_literal: true

module WorkloadPaths
  class Path6297
    INDEX = 6297
    MODEL_OFFSETS = [184, 185, 195, 96, 62, 18, 124, 86, 4, 69].freeze
    SALT = 76129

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
