# frozen_string_literal: true

module WorkloadPaths
  class Path5929
    INDEX = 5929
    MODEL_OFFSETS = [179, 197, 13, 121, 128, 59, 122, 88].freeze
    SALT = 35216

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
