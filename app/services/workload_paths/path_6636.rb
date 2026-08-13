# frozen_string_literal: true

module WorkloadPaths
  class Path6636
    INDEX = 6636
    MODEL_OFFSETS = [65, 35, 182, 4, 38, 66, 100, 85, 180, 88].freeze
    SALT = 54944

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
