# frozen_string_literal: true

module WorkloadPaths
  class Path6732
    INDEX = 6732
    MODEL_OFFSETS = [136, 131, 32, 128, 59, 47, 61].freeze
    SALT = 11760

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
