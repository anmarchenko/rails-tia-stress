# frozen_string_literal: true

module WorkloadPaths
  class Path6230
    INDEX = 6230
    MODEL_OFFSETS = [94, 132, 43, 45, 112, 126, 72, 29].freeze
    SALT = 76542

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
