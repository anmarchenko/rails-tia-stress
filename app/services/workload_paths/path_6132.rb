# frozen_string_literal: true

module WorkloadPaths
  class Path6132
    INDEX = 6132
    MODEL_OFFSETS = [168, 72, 88, 24, 70, 131, 199, 149, 58, 157, 96, 180].freeze
    SALT = 75774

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
