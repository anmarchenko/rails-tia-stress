# frozen_string_literal: true

module WorkloadPaths
  class Path6584
    INDEX = 6584
    MODEL_OFFSETS = [0, 117, 36, 85, 98, 90, 17, 183, 171].freeze
    SALT = 58295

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
