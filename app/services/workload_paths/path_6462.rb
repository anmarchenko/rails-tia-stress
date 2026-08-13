# frozen_string_literal: true

module WorkloadPaths
  class Path6462
    INDEX = 6462
    MODEL_OFFSETS = [132, 8, 144, 75, 130, 84, 184, 128, 61].freeze
    SALT = 41489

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
