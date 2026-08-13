# frozen_string_literal: true

module WorkloadPaths
  class Path3262
    INDEX = 3262
    MODEL_OFFSETS = [195, 152, 112, 53, 30, 61, 25, 171, 83, 115].freeze
    SALT = 29065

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
