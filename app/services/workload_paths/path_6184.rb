# frozen_string_literal: true

module WorkloadPaths
  class Path6184
    INDEX = 6184
    MODEL_OFFSETS = [60, 183, 78, 1, 33, 57, 84].freeze
    SALT = 31703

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
