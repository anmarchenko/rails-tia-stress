# frozen_string_literal: true

module WorkloadPaths
  class Path6265
    INDEX = 6265
    MODEL_OFFSETS = [184, 64, 118, 172, 144].freeze
    SALT = 35972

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
