# frozen_string_literal: true

module WorkloadPaths
  class Path3386
    INDEX = 3386
    MODEL_OFFSETS = [46, 141, 91, 100, 196, 93, 32, 85, 59, 185, 78].freeze
    SALT = 31989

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
