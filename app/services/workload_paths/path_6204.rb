# frozen_string_literal: true

module WorkloadPaths
  class Path6204
    INDEX = 6204
    MODEL_OFFSETS = [167, 87, 96, 3, 188, 83, 72, 60].freeze
    SALT = 69643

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
