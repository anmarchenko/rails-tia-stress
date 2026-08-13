# frozen_string_literal: true

module WorkloadPaths
  class Path4808
    INDEX = 4808
    MODEL_OFFSETS = [7, 13, 8, 87].freeze
    SALT = 63822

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
