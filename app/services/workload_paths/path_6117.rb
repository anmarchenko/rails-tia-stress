# frozen_string_literal: true

module WorkloadPaths
  class Path6117
    INDEX = 6117
    MODEL_OFFSETS = [65, 7, 51, 191, 173, 36, 116].freeze
    SALT = 48373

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
