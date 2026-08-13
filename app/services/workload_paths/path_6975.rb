# frozen_string_literal: true

module WorkloadPaths
  class Path6975
    INDEX = 6975
    MODEL_OFFSETS = [176, 50, 168, 55, 96, 174, 147, 188, 193, 194, 35].freeze
    SALT = 78500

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
