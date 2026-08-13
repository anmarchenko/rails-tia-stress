# frozen_string_literal: true

module WorkloadPaths
  class Path6376
    INDEX = 6376
    MODEL_OFFSETS = [35, 175, 70, 176, 140].freeze
    SALT = 26183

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
