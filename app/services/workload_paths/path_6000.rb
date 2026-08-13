# frozen_string_literal: true

module WorkloadPaths
  class Path6000
    INDEX = 6000
    MODEL_OFFSETS = [6, 54, 63, 141, 159, 117, 18, 95, 199, 171].freeze
    SALT = 10312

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
