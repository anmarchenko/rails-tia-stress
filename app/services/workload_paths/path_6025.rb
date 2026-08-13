# frozen_string_literal: true

module WorkloadPaths
  class Path6025
    INDEX = 6025
    MODEL_OFFSETS = [32, 181, 122, 63, 177, 148, 12, 197, 35, 86, 24, 60].freeze
    SALT = 27875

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
