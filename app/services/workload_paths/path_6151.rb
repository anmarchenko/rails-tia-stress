# frozen_string_literal: true

module WorkloadPaths
  class Path6151
    INDEX = 6151
    MODEL_OFFSETS = [31, 116, 49, 81, 0, 172, 174, 85, 13, 150, 126, 5].freeze
    SALT = 80397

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
