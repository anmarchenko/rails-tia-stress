# frozen_string_literal: true

module WorkloadPaths
  class Path0355
    INDEX = 355
    MODEL_OFFSETS = [191, 54, 11, 154, 2, 122, 29].freeze
    SALT = 38414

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
