# frozen_string_literal: true

module WorkloadPaths
  class Path6598
    INDEX = 6598
    MODEL_OFFSETS = [106, 197, 47, 128, 5, 36, 84, 68].freeze
    SALT = 99302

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
