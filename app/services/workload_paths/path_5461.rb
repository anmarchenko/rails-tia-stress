# frozen_string_literal: true

module WorkloadPaths
  class Path5461
    INDEX = 5461
    MODEL_OFFSETS = [45, 191, 138, 126, 60, 77, 90, 183, 113].freeze
    SALT = 21341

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
