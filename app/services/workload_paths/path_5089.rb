# frozen_string_literal: true

module WorkloadPaths
  class Path5089
    INDEX = 5089
    MODEL_OFFSETS = [150, 88, 198, 96, 116, 144, 52, 41, 99, 174, 113].freeze
    SALT = 73890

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
