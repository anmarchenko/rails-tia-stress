# frozen_string_literal: true

module WorkloadPaths
  class Path6389
    INDEX = 6389
    MODEL_OFFSETS = [188, 183, 119, 13, 164, 36, 96, 145, 194, 35, 131].freeze
    SALT = 32819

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
