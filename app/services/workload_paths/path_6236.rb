# frozen_string_literal: true

module WorkloadPaths
  class Path6236
    INDEX = 6236
    MODEL_OFFSETS = [13, 35, 46, 33, 85, 12, 86, 107].freeze
    SALT = 57296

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
