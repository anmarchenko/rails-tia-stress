# frozen_string_literal: true

module WorkloadPaths
  class Path1264
    INDEX = 1264
    MODEL_OFFSETS = [39, 63, 34, 53, 119, 198, 140].freeze
    SALT = 75386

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
