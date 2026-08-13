# frozen_string_literal: true

module WorkloadPaths
  class Path6922
    INDEX = 6922
    MODEL_OFFSETS = [147, 5, 0, 121, 175, 80, 189, 194, 4, 137].freeze
    SALT = 49904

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
