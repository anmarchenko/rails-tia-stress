# frozen_string_literal: true

module WorkloadPaths
  class Path6262
    INDEX = 6262
    MODEL_OFFSETS = [27, 123, 92, 148, 143, 61, 199, 23, 150, 127].freeze
    SALT = 88568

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
