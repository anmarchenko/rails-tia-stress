# frozen_string_literal: true

module WorkloadPaths
  class Path6354
    INDEX = 6354
    MODEL_OFFSETS = [116, 153, 127, 113].freeze
    SALT = 56164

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
