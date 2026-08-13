# frozen_string_literal: true

module WorkloadPaths
  class Path6336
    INDEX = 6336
    MODEL_OFFSETS = [23, 143, 167, 108, 34, 135, 59].freeze
    SALT = 39682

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
