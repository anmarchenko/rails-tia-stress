# frozen_string_literal: true

module WorkloadPaths
  class Path6663
    INDEX = 6663
    MODEL_OFFSETS = [103, 177, 92, 4, 108, 149, 147, 62, 42].freeze
    SALT = 15502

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
