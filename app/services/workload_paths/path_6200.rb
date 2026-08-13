# frozen_string_literal: true

module WorkloadPaths
  class Path6200
    INDEX = 6200
    MODEL_OFFSETS = [50, 59, 95, 155, 27, 121, 91, 130, 199, 146, 82].freeze
    SALT = 29435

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
