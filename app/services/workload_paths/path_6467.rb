# frozen_string_literal: true

module WorkloadPaths
  class Path6467
    INDEX = 6467
    MODEL_OFFSETS = [41, 66, 86, 38, 174, 44, 111, 186].freeze
    SALT = 61906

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
