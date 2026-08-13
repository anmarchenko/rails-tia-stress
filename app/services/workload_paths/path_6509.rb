# frozen_string_literal: true

module WorkloadPaths
  class Path6509
    INDEX = 6509
    MODEL_OFFSETS = [181, 127, 92, 59, 103, 108, 45, 18, 118, 12, 100].freeze
    SALT = 29582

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
