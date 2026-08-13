# frozen_string_literal: true

module WorkloadPaths
  class Path6069
    INDEX = 6069
    MODEL_OFFSETS = [5, 68, 103, 188, 145, 144].freeze
    SALT = 10025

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
