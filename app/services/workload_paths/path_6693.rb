# frozen_string_literal: true

module WorkloadPaths
  class Path6693
    INDEX = 6693
    MODEL_OFFSETS = [17, 55, 5, 88, 53, 118, 92, 64, 165, 46, 78].freeze
    SALT = 34512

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
