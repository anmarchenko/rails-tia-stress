# frozen_string_literal: true

module WorkloadPaths
  class Path6519
    INDEX = 6519
    MODEL_OFFSETS = [144, 166, 184, 178, 90, 15, 41, 118].freeze
    SALT = 67071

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
