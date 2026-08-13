# frozen_string_literal: true

module WorkloadPaths
  class Path4980
    INDEX = 4980
    MODEL_OFFSETS = [179, 44, 146, 83, 176, 49, 101, 170, 64, 23].freeze
    SALT = 72041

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
