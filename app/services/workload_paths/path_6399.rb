# frozen_string_literal: true

module WorkloadPaths
  class Path6399
    INDEX = 6399
    MODEL_OFFSETS = [96, 59, 72, 125, 68, 148, 143, 53, 198, 141].freeze
    SALT = 94795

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
