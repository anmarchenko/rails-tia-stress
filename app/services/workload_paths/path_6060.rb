# frozen_string_literal: true

module WorkloadPaths
  class Path6060
    INDEX = 6060
    MODEL_OFFSETS = [59, 47, 66, 41, 14, 11, 15, 36].freeze
    SALT = 46116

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
