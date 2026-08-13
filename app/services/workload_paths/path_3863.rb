# frozen_string_literal: true

module WorkloadPaths
  class Path3863
    INDEX = 3863
    MODEL_OFFSETS = [62, 154, 81, 46, 166, 110, 133, 71, 131].freeze
    SALT = 63900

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
