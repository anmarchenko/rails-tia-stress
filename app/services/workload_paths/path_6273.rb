# frozen_string_literal: true

module WorkloadPaths
  class Path6273
    INDEX = 6273
    MODEL_OFFSETS = [189, 62, 35, 191, 2, 72, 39, 112, 85, 137].freeze
    SALT = 90966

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
