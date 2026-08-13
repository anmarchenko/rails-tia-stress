# frozen_string_literal: true

module WorkloadPaths
  class Path6655
    INDEX = 6655
    MODEL_OFFSETS = [195, 54, 48, 80, 78, 126, 199, 185].freeze
    SALT = 89286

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
