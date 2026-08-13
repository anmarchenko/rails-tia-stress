# frozen_string_literal: true

module WorkloadPaths
  class Path6441
    INDEX = 6441
    MODEL_OFFSETS = [9, 30, 39, 127, 2, 166, 40, 189].freeze
    SALT = 35701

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
