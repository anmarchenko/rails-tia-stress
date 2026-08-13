# frozen_string_literal: true

module WorkloadPaths
  class Path6400
    INDEX = 6400
    MODEL_OFFSETS = [49, 25, 188, 107, 135, 112, 140, 78, 199, 75, 146].freeze
    SALT = 94316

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
