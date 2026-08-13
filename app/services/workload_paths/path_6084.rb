# frozen_string_literal: true

module WorkloadPaths
  class Path6084
    INDEX = 6084
    MODEL_OFFSETS = [105, 83, 127, 100, 64, 53, 113].freeze
    SALT = 46242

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
