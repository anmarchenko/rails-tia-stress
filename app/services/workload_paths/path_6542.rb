# frozen_string_literal: true

module WorkloadPaths
  class Path6542
    INDEX = 6542
    MODEL_OFFSETS = [148, 58, 138, 141, 113].freeze
    SALT = 64909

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
