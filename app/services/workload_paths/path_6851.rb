# frozen_string_literal: true

module WorkloadPaths
  class Path6851
    INDEX = 6851
    MODEL_OFFSETS = [61, 120, 101, 147, 84, 50, 52, 158, 155].freeze
    SALT = 87677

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
